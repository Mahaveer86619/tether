import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tether/domain/entities/entities.dart';
import 'package:tether/domain/repositories/repositories.dart';
import 'package:tether/gen/tether/v1/render.pb.dart' as rpb;
import 'package:tether/injection.dart';
import 'package:tether/presentation/app.dart';

import '../helpers/fakes.dart';

Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  late FakeHubRepository repo;

  setUp(() async {
    await sl.reset();
    repo = FakeHubRepository(HubSnapshot(
      status: ConnectionStatus.connected,
      hubVersion: '0.17.0',
      hubNode: 'minipc',
      nodes: {'laptop': laptop, 'minipc': minipc},
      sessions: {'s1': session('s1', cwd: '/srv/app')},
      // Last active long ago, so opening it shows the recap.
      chats: {'c1': Chat(id: 'c1', title: 'Fix login', activeSession: 's1', links: const [ChatLink(session: 's1')], updated: DateTime.now())},
    ));
    sl
      ..registerSingleton<HubRepository>(repo)
      ..registerSingleton<TransferRepository>(FakeTransferRepository())
      ..registerSingleton<SettingsRepository>(FakeSettingsRepository()..saved = const HubConnection(url: 'ws://100.64.0.1:7420/ws', token: 't'))
      ..registerSingleton<UpdateRepository>(FakeUpdateRepository())
      ..registerSingleton<TailscaleRepository>(FakeTailscale())
      ..registerSingleton<HubProbe>(FakeHubProbe())
      ..registerSingleton<NotifyDevice>(FakeNotifyDevice())
      ..registerSingleton<DesktopUpdater>(FakeDesktopUpdater());
    configureDependencies(withData: false);
  });

  Future<void> openChat(WidgetTester tester, [Size size = const Size(1400, 1000)]) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const TetherApp());
    await settle(tester);
    await tester.tap(find.byKey(const Key('nav-chats')));
    await settle(tester);
    await tester.tap(find.byKey(const Key('chat-c1')));
    await settle(tester);
  }

  testWidgets('the header bell is off until turned on, and sets the chat\'s flag', (tester) async {
    await openChat(tester);
    expect(find.byIcon(Icons.notifications_none_rounded), findsOneWidget);
    expect(find.byIcon(Icons.notifications_active_rounded), findsNothing);

    await tester.tap(find.byKey(const Key('chat-notify')));
    await settle(tester);
    expect(repo.notifyChanges, [('c1', true)]);
    expect(find.byIcon(Icons.notifications_active_rounded), findsOneWidget);

    await tester.tap(find.byKey(const Key('chat-notify')));
    await settle(tester);
    expect(repo.notifyChanges.last, ('c1', false));
    expect(find.byIcon(Icons.notifications_none_rounded), findsOneWidget);
  });

  testWidgets('on a phone the switch is in the header menu', (tester) async {
    await openChat(tester, const Size(400, 860));
    expect(find.byKey(const Key('chat-notify')), findsNothing);
    await tester.tap(find.byTooltip('More'));
    await settle(tester);
    await tester.tap(find.byKey(const Key('chat-notify')));
    await settle(tester);
    expect(repo.notifyChanges, [('c1', true)]);
  });

  testWidgets('the one-time prompt in the chat asks, and answering sets the same flag', (tester) async {
    await openChat(tester);
    repo.emitTimeline('s1', [rpb.TimelineItem(itemId: 'notify-prompt', notifyPrompt: rpb.NotifyPrompt(text: 'Turn on notifications for this chat?'))]);
    await settle(tester);
    expect(find.text('Turn on notifications for this chat?'), findsOneWidget);

    await tester.tap(find.byKey(const Key('notify-prompt-yes')));
    await settle(tester);
    expect(repo.notifyChanges, [('c1', true)]);
    expect(find.text('Notifications are on for this chat.'), findsOneWidget);
    expect(find.byKey(const Key('notify-prompt-yes')), findsNothing, reason: 'answered once');
    expect(find.byIcon(Icons.notifications_active_rounded), findsWidgets);
  });

  testWidgets('declining the prompt leaves notifications off', (tester) async {
    await openChat(tester);
    repo.emitTimeline('s1', [rpb.TimelineItem(itemId: 'notify-prompt', notifyPrompt: rpb.NotifyPrompt(text: 'Turn on notifications for this chat?'))]);
    await settle(tester);
    await tester.tap(find.byKey(const Key('notify-prompt-no')));
    await settle(tester);
    expect(repo.notifyChanges, [('c1', false)]);
    expect(find.text('Notifications are off for this chat.'), findsOneWidget);
  });
}
