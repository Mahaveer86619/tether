import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../gen/tether/v1/render.pb.dart' as pb;
import '../chats/chats_cubit.dart';
import '../hub/hub_cubit.dart';
import '../session/session_bloc.dart';
import '../theme/theme.dart';

/// The hub's one-time question after a chat's first finished turn: turn on
/// notifications for it? Answering sets the chat's flag, the same one as the
/// bell in the header; once it is set the card says how it was answered.
class NotifyPromptCard extends StatelessWidget {
  const NotifyPromptCard({super.key, required this.prompt});

  final pb.NotifyPrompt prompt;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final session = context.read<SessionBloc>().state.sessionId;
    final chat = context.select<HubCubit, ({String id, bool? notify})?>((h) {
      final x = h.state.hub.chatOf(session);
      return x == null ? null : (id: x.id, notify: x.notify);
    });
    final text = prompt.text.isEmpty ? 'Turn on notifications for this chat?' : prompt.text;
    final answered = chat?.notify;
    return Container(
      key: const Key('notify-prompt'),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: c.surface, borderRadius: context.round(10), border: Border.all(color: c.border)),
      child: Row(
        children: [
          Icon(answered == true ? Icons.notifications_active_rounded : Icons.notifications_none_rounded, size: 18, color: answered == true ? c.accent : c.muted),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              answered == null ? text : (answered ? 'Notifications are on for this chat.' : 'Notifications are off for this chat.'),
              style: const TextStyle(fontSize: 13.5),
            ),
          ),
          if (chat != null && answered == null) ...[
            TextButton(key: const Key('notify-prompt-no'), onPressed: () => context.read<ChatsCubit>().setNotify(chat.id, on: false), child: const Text('Not now')),
            FilledButton(key: const Key('notify-prompt-yes'), onPressed: () => context.read<ChatsCubit>().setNotify(chat.id, on: true), child: const Text('Turn on')),
          ],
        ],
      ),
    );
  }
}
