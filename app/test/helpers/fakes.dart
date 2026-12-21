import 'dart:async';

import 'package:fixnum/fixnum.dart';
import 'package:tether/core/error/failures.dart';
import 'package:tether/core/result.dart';
import 'package:tether/data/datasources/hub_cache.dart';
import 'package:tether/data/datasources/hub_endpoint.dart';
import 'package:tether/data/datasources/hub_socket.dart';
import 'package:tether/domain/entities/entities.dart';
import 'package:tether/domain/entities/prompt_desk.dart';
import 'package:tether/domain/repositories/prompt_desk_repository.dart';
import 'package:tether/domain/repositories/repositories.dart';
import 'package:tether/gen/tether/v1/render.pb.dart' as rpb;
import 'package:tether/gen/tether/v1/tether.pb.dart' as pb;

/// A hub repository driven by the test.
class FakeHubRepository implements HubRepository {
  FakeHubRepository([HubSnapshot? initial]) : _snap = initial ?? const HubSnapshot();

  HubSnapshot _snap;
  final _hub = StreamController<HubSnapshot>.broadcast();
  final timelines = <String, StreamController<TimelineSnapshot>>{};
  final sent = <(String, String, bool)>[];
  final created = <NewSessionRequest>[];
  final decided = <(String, bool)>[];
  final interrupted = <String>[];
  final archivedCalls = <(String, bool)>[];
  final globalCalls = <(String, bool)>[];
  final attachmentsSent = <List<String>>[];
  final paired = <(String, String, String)>[];
  final sharedPreferences = <Appearance>[];
  var devices = <PairedDevice>[const PairedDevice(id: 'd1', kind: 'client', name: 'Pixel', platform: 'android')];
  final ended = <String>[];
  final answered = <Map<String, String>>[];
  final options = <int>[];
  final clientIds = <String>[];
  final modes = <(String, PermissionMode, Duration?)>[];
  final keysSent = <(String, List<String>, String)>[];
  var screenText = '';
  var disconnected = false;

  Result<String> Function(String session, bool fork)? onSend;
  Result<String>? createResult;
  Result<void>? decideResult;

  void emitHub(HubSnapshot s) {
    _snap = s;
    _hub.add(s);
  }

  void emitTimeline(String id, List<rpb.TimelineItem> items, {bool loading = false, int version = 1}) =>
      timelines[id]!.add(TimelineSnapshot(sessionId: id, items: items, loading: loading, version: version));

  @override
  HubSnapshot get current => _snap;

  @override
  void connect(HubConnection connection) {}

  final activity = <bool>[];

  @override
  void setActive({required bool active}) => activity.add(active);

  @override
  Future<void> disconnect() async {
    disconnected = true;
    emitHub(const HubSnapshot());
  }

  var retries = 0;

  @override
  void retryNow() {
    retries++;
    onRetry?.call();
  }

  /// What a retry does in a test, e.g. connecting.
  void Function()? onRetry;

  /// What [probe] answers.
  var alive = true;

  @override
  Future<bool> probe({Duration timeout = const Duration(seconds: 3)}) async => alive;

  @override
  Stream<HubSnapshot> watchHub() async* {
    yield _snap;
    yield* _hub.stream;
  }

  @override
  Stream<TimelineSnapshot> watchTimeline(String sessionId) async* {
    final c = timelines.putIfAbsent(sessionId, StreamController<TimelineSnapshot>.broadcast);
    yield TimelineSnapshot(sessionId: sessionId);
    yield* c.stream;
  }

  @override
  Future<Result<String>> createSession(NewSessionRequest request) async {
    created.add(request);
    return createResult ?? const Ok('new-session');
  }

  @override
  Future<Result<String>> sendMessage(String sessionId, String text,
      {bool fork = false, List<String> attachments = const [], String clientId = ''}) async {
    sent.add((sessionId, text, fork));
    clientIds.add(clientId);
    attachmentsSent.add(attachments);
    return onSend?.call(sessionId, fork) ?? Ok(fork ? 'fork-of-$sessionId' : sessionId);
  }

  @override
  Future<Result<void>> interrupt(String sessionId) async {
    interrupted.add(sessionId);
    return const Ok(null);
  }

  @override
  Future<Result<void>> endSession(String sessionId) async {
    ended.add(sessionId);
    return const Ok(null);
  }

  @override
  Future<Result<void>> savePreferences(Appearance appearance) async {
    sharedPreferences.add(appearance);
    return const Ok(null);
  }

  UsageSummary usageSummary = const UsageSummary(
    nodes: [
      NodeUsage(
        node: 'minipc',
        window: UsageTotals(input: 1000, output: 500, messages: 3),
        plan: PlanUsage(limits: [PlanLimit(label: 'session', percent: 9, resets: 'Oct 12, 3:20am'), PlanLimit(label: 'week (all models)', percent: 10)]),
      ),
      NodeUsage(
        node: 'laptop',
        plan: PlanUsage(limits: [PlanLimit(label: 'session', percent: 9, resets: 'Oct 12, 3:19am'), PlanLimit(label: 'week (all models)', percent: 10)]),
      ),
    ],
    sessions: [SessionUsage(session: 's1', total: UsageTotals(input: 1000, output: 500, messages: 3))],
  );

  var roots = <WorkspaceRoot>[const WorkspaceRoot(node: 'minipc', path: '/srv')];

  @override
  Future<Result<List<WorkspaceRoot>>> workspaces() async => Ok(roots);

  @override
  Future<Result<List<WorkspaceRoot>>> setWorkspaceRoot(WorkspaceRoot root, {required bool remove}) async {
    roots = [...roots.where((r) => r != root), if (!remove) root];
    return Ok(roots);
  }

  @override
  Future<Result<UsageSummary>> usage() async => Ok(usageSummary);

  var skillList = <SkillInfo>[];
  final skillDetails = <String, SkillDetail>{};
  final skillDecisions = <(String, SkillDecision, int)>[];
  final skillDrafts = <String>[];

  ChatDesk desk = const ChatDesk();
  final deskCalls = <String>[];

  @override
  Future<Result<ChatDesk>> chatDesk(String chatId) async => Ok(desk);

  @override
  Future<Result<ChatDesk>> setChatRemind(String chatId, {required bool on}) async {
    deskCalls.add('remind:$chatId:$on');
    desk = ChatDesk(recap: desk.recap, tokens: desk.tokens, handoffAt: desk.handoffAt, remind: on, rules: desk.rules, prompts: desk.prompts);
    return Ok(desk);
  }

  @override
  Future<Result<CarryResult>> rewindChat(String chatId, String itemId, {String session = ''}) async {
    deskCalls.add('rewind:$chatId:$itemId');
    final p = desk.prompts.firstWhere((p) => p.itemId == itemId, orElse: () => ChatPrompt(itemId: itemId, n: 0, text: ''));
    final next = 'rewound-$itemId';
    final c = _snap.chats[chatId];
    if (c != null) {
      emitHub(_snap.copyWith(
        sessions: {..._snap.sessions, next: Session(id: next, node: 'minipc', title: 'Session $next', state: SessionState.ready, host: SessionHost.tmux, cwd: '/srv/app')},
        chats: {..._snap.chats, chatId: Chat(id: c.id, title: c.title, target: c.target, updated: c.updated, activeSession: next, links: [...c.links, ChatLink(session: next, role: 'moved')])},
      ));
    }
    return Ok(CarryResult(session: next, text: p.text, prompt: p.n));
  }

  @override
  Future<Result<CarryResult>> handoffChat(String chatId, {String text = ''}) async {
    deskCalls.add('handoff:$chatId');
    return const Ok(CarryResult(session: 'handoff-session', text: 'summary'));
  }

  ChatRemote remote = const ChatRemote();
  final projectFileList = <String, List<ProjectFile>>{};
  final remoteCalls = <String>[];

  @override
  Future<Result<ChatRemote>> chatRemote(String chatId) async => Ok(remote);

  @override
  Future<Result<void>> setChatRemote(String chatId, {required bool on, String node = '', bool allowSecrets = false}) async {
    remoteCalls.add('${on ? 'on' : 'off'}:$chatId:$node:$allowSecrets');
    remote = on ? ChatRemote(on: true, repo: remote.repo, sourceNode: node, mirrorNode: 'laptop', state: 'synced') : ChatRemote(repo: remote.repo);
    return const Ok(null);
  }

  @override
  Future<Result<List<ProjectFile>>> projectFiles(String repo) async => Ok(projectFileList[repo] ?? const []);

  @override
  Future<Result<void>> putProjectFile(String repo, String path, String content) async {
    projectFileList[repo] = [...(projectFileList[repo] ?? const []).where((f) => f.path != path), ProjectFile(path: path, keys: [for (final l in content.split('\n')) if (l.contains('=')) l.split('=').first])];
    return const Ok(null);
  }

  @override
  Future<Result<void>> deleteProjectFile(String repo, String path) async {
    projectFileList[repo] = [...(projectFileList[repo] ?? const []).where((f) => f.path != path)];
    return const Ok(null);
  }

  @override
  Future<Result<List<SkillInfo>>> skills() async => Ok(skillList);

  @override
  Future<Result<SkillDetail>> skill(String name) async => skillDetails[name] == null ? const Err(NotFoundFailure('skill')) : Ok(skillDetails[name]!);

  @override
  Future<Result<SkillInfo>> decideSkill(String name, {required SkillDecision decision, int version = 0}) async {
    skillDecisions.add((name, decision, version));
    final i = skillList.indexWhere((s) => s.name == name);
    if (i < 0) return const Err(NotFoundFailure('skill'));
    final old = skillList[i];
    final next = SkillInfo(
      name: old.name,
      description: old.description,
      status: decision == SkillDecision.approve ? 'active' : old.status,
      mutating: old.mutating,
      source: old.source,
      version: decision == SkillDecision.rollback ? old.version + 1 : old.version,
      updated: old.updated,
    );
    skillList = decision == SkillDecision.dismiss ? ([...skillList]..removeAt(i)) : ([...skillList]..[i] = next);
    return Ok(next);
  }

  @override
  Future<Result<String>> draftSkill(String example) async {
    skillDrafts.add(example);
    return const Ok('draft-session');
  }

  RoutineReport routineReport = const RoutineReport();
  final routineRequests = <(int, int)>[];

  @override
  Future<Result<RoutineReport>> routines({int days = 30, int runs = 3}) async {
    routineRequests.add((days, runs));
    return Ok(routineReport);
  }

  List<ConnectedClient>? clientList = const [
    ConnectedClient(name: 'Pixel (android)', platform: 'android', appVersion: '0.14.0', deviceId: 'd1'),
  ];

  @override
  Future<Result<List<ConnectedClient>>> clients() async => clientList == null ? const Err(NotFoundFailure('clients')) : Ok(clientList!);

  @override
  Future<Result<List<TailnetDevice>>> tailnet() async => const Ok([
        TailnetDevice(name: 'minipc', os: 'linux', online: true, isHub: true, node: 'minipc'),
        TailnetDevice(name: 'mobile', os: 'android', online: true, clients: ['Pixel']),
        TailnetDevice(name: 'old-laptop', os: 'windows'),
      ]);

  @override
  Future<Result<PairingInvite>> createPairingInvite() async =>
      Ok(PairingInvite(code: 'ABCDE-FGHJK', expires: DateTime(2030), hubUrl: 'ws://100.64.0.1:7420/ws'));

  @override
  Future<Result<List<PairedDevice>>> listDevices() async => Ok(devices);

  var hostedPages = <HostedPage>[];
  var codebaseList = <Codebase>[];
  final snapshotted = <String>[];

  @override
  Future<Result<List<Codebase>>> codebases() async => Ok(codebaseList);

  @override
  Future<Result<void>> snapshotCodebase(String id) async {
    snapshotted.add(id);
    return const Ok(null);
  }

  @override
  Future<Result<List<HostedPage>>> pages({String session = ''}) async =>
      Ok([for (final p in hostedPages) if (session.isEmpty || p.session == session) p]);

  String joinedAs = '';
  var team = const [
    TeamUser(id: 'u1', name: 'Owner', role: 'admin'),
    TeamUser(id: 'u2', name: 'Teammate'),
  ];
  final shares = <(String, String, DeviceAccess?)>[];
  final shareWindows = <(int, int, String, String)>[];
  final bookings = <(String, String, DateTime, DateTime, String)>[];
  final cancelledSlots = <String>[];

  @override
  Future<Result<List<TeamUser>>> users() async => Ok(team);

  @override
  Future<Result<PairingInvite>> createTeamInvite() async =>
      Ok(PairingInvite(code: 'TEAM1-INVIT', expires: DateTime(2030), hubUrl: 'ws://100.64.0.1:7420/ws'));

  @override
  Future<Result<void>> removeUser(String id) async {
    team = [for (final u in team) if (u.id != id) u];
    return const Ok(null);
  }

  @override
  Future<Result<void>> shareDevice(
    String node,
    String user,
    DeviceAccess access, {
    int startHour = 0,
    int endHour = 0,
    String days = '',
    String timezone = '',
  }) async {
    shares.add((node, user, access));
    shareWindows.add((startHour, endHour, days, timezone));
    return const Ok(null);
  }

  @override
  Future<Result<void>> unshareDevice(String node, String user) async {
    shares.add((node, user, null));
    return const Ok(null);
  }

  @override
  Future<Result<List<DeviceSlot>>> deviceSlots(String node) async => const Ok([]);

  @override
  Future<Result<DeviceSlot>> bookSlot(String node, String user, DateTime start, DateTime end, {String notes = ''}) async {
    bookings.add((node, user, start, end, notes));
    return Ok(DeviceSlot(id: 'slot1', node: node, user: user, start: start, end: end, notes: notes));
  }

  @override
  Future<Result<void>> cancelSlot(String node, String slot) async {
    cancelledSlots.add(slot);
    return const Ok(null);
  }

  @override
  Future<Result<void>> revokeDevice(String id) async {
    devices = devices.where((d) => d.id != id).toList();
    return const Ok(null);
  }

  @override
  Future<Result<String>> pair({
    required String url,
    required String code,
    required String fingerprint,
    required String name,
    required String platform,
    String userName = '',
  }) async {
    paired.add((url, code, fingerprint));
    joinedAs = userName;
    return code == 'ABCDE-FGHJK' ? const Ok('device-token') : const Err(UnauthorizedFailure());
  }

  @override
  Future<Result<void>> setGlobal(String sessionId, {required bool global}) async {
    globalCalls.add((sessionId, global));
    return const Ok(null);
  }

  @override
  Future<Result<String>> continueOnHub(String sessionId, String text) async {
    sent.add((sessionId, text, true));
    return Ok('continued-$sessionId');
  }

  final chatsCreated = <NewChatRequest>[];
  final retargets = <(String, ChatTarget, bool)>[];
  final chatSends = <(String, String)>[];
  var suggestions = const TargetSuggestions();
  final suggestionPrompts = <String>[];

  Result<Chat> _updateChat(String id, Chat Function(Chat c) change) {
    final c = _snap.chats[id];
    if (c == null) return Err(NotFoundFailure('chat $id'));
    final next = change(c);
    emitHub(_snap.copyWith(chats: {..._snap.chats, id: next}));
    return Ok(next);
  }

  @override
  Future<Result<Chat>> createChat(NewChatRequest request) async {
    chatsCreated.add(request);
    final id = 'chat-${chatsCreated.length}';
    final session = 'new-session-${chatsCreated.length}';
    final chat = Chat(
      id: id,
      title: request.prompt.split('\n').first,
      target: request.target ?? const ChatTarget(mode: TargetMode.auto, node: 'minipc', cwd: '/srv/app', reason: 'matched "app"'),
      activeSession: session,
      links: [ChatLink(session: session)],
      updated: DateTime.now(),
    );
    emitHub(_snap.copyWith(
      chats: {..._snap.chats, id: chat},
      sessions: {..._snap.sessions, session: Session(id: session, node: 'minipc', title: chat.title, state: SessionState.running, host: SessionHost.headless, updated: DateTime.now())},
      chatProjectIds: request.project.isEmpty ? null : {..._snap.chatProjectIds, id: request.project},
    ));
    return Ok(chat);
  }

  bool _inFolders(Chat c, Set<String> keys) {
    final f = _snap.projectOf(c);
    return f != null && keys.contains(folderKey(f.node, f.cwd));
  }

  @override
  Future<Result<ProjectInfo>> createProject({String name = '', List<ProjectFolder> folders = const []}) async {
    final p = ProjectInfo(id: 'p-${_snap.projectInfos.length + 1}', name: name.isNotEmpty ? name : folders.first.cwd.split('/').last, folders: folders, created: DateTime.now());
    final keys = {for (final f in folders) f.key};
    emitHub(_snap.copyWith(
      projectsSupported: true,
      projectInfos: {..._snap.projectInfos, p.id: p},
      chatProjectIds: {
        ..._snap.chatProjectIds,
        for (final c in _snap.chats.values)
          if (!_snap.chatProjectIds.containsKey(c.id) && _inFolders(c, keys)) c.id: p.id,
      },
    ));
    return Ok(p);
  }

  @override
  Future<Result<ProjectInfo>> addProjectFolder(String projectId, ProjectFolder folder) async {
    final old = _snap.projectInfos[projectId]!;
    final p = ProjectInfo(id: old.id, name: old.name, folders: [...old.folders, folder], created: old.created);
    emitHub(_snap.copyWith(projectInfos: {..._snap.projectInfos, p.id: p}));
    return Ok(p);
  }

  @override
  Future<Result<void>> setChatProject(String chatId, String projectId) async {
    emitHub(_snap.copyWith(chatProjectIds: projectId.isEmpty ? ({..._snap.chatProjectIds}..remove(chatId)) : {..._snap.chatProjectIds, chatId: projectId}));
    return const Ok(null);
  }

  @override
  Future<Result<Chat>> chatForSession(String sessionId) async {
    final existing = _snap.chatOf(sessionId);
    if (existing != null) return Ok(existing);
    final s = _snap.sessions[sessionId];
    final chat = Chat(
      id: 'chat-of-$sessionId',
      title: s?.title ?? '',
      activeSession: sessionId,
      links: [ChatLink(session: sessionId)],
      target: ChatTarget(mode: TargetMode.manual, node: s?.node ?? '', cwd: s?.cwd ?? ''),
    );
    emitHub(_snap.copyWith(chats: {..._snap.chats, chat.id: chat}));
    return Ok(chat);
  }

  @override
  Future<Result<Chat>> renameChat(String chatId, String title) async => _updateChat(
        chatId,
        (c) => Chat(id: c.id, title: title.isEmpty ? 'Auto title' : title, titleByUser: title.isNotEmpty, target: c.target, activeSession: c.activeSession, links: c.links, updated: c.updated),
      );

  final deletedChats = <String>[];
  var notifyTokens = 0;
  var testNotifications = 0;
  Failure? notifyFailure;

  @override
  Future<Result<NotifyAccess>> notifyAccess(String installId) async {
    if (notifyFailure != null) return Err(notifyFailure!);
    notifyTokens++;
    return Ok(NotifyAccess(token: 'token-$notifyTokens'));
  }

  @override
  Future<Result<void>> sendTestNotification() async {
    testNotifications++;
    return const Ok(null);
  }

  @override
  Future<Result<void>> deleteChat(String chatId) async {
    deletedChats.add(chatId);
    emitHub(_snap.copyWith(chats: {..._snap.chats}..remove(chatId)));
    return const Ok(null);
  }

  @override
  Future<Result<Chat>> setChatArchived(String chatId, {required bool archived}) async => _updateChat(
        chatId,
        (c) => Chat(id: c.id, title: c.title, titleByUser: c.titleByUser, target: c.target, activeSession: c.activeSession, links: c.links, updated: c.updated, archived: archived),
      );

  final notifyChanges = <(String, bool)>[];

  @override
  Future<Result<Chat>> setChatNotify(String chatId, {required bool on}) async {
    notifyChanges.add((chatId, on));
    return _updateChat(
      chatId,
      (c) => Chat(id: c.id, title: c.title, titleByUser: c.titleByUser, target: c.target, activeSession: c.activeSession, links: c.links, updated: c.updated, archived: c.archived, notify: on),
    );
  }

  @override
  Future<Result<String>> sendToChat(String chatId, String text, {List<String> attachments = const [], String clientId = ''}) async {
    chatSends.add((chatId, text));
    return Ok(_snap.chats[chatId]?.activeSession ?? '');
  }

  @override
  Future<Result<Chat>> setChatTarget(String chatId, ChatTarget target, {bool move = true, String text = ''}) async {
    retargets.add((chatId, target, move));
    return _updateChat(
      chatId,
      (c) => Chat(id: c.id, title: c.title, titleByUser: c.titleByUser, target: target, activeSession: c.activeSession, links: c.links, updated: c.updated),
    );
  }

  @override
  Future<Result<Chat>> linkSession(String chatId, String sessionId, {bool unlink = false}) async => _updateChat(
        chatId,
        (c) => Chat(
          id: c.id,
          title: c.title,
          target: c.target,
          activeSession: c.activeSession,
          updated: c.updated,
          links: unlink ? [for (final l in c.links) if (l.session != sessionId) l] : [...c.links, ChatLink(session: sessionId, role: 'linked')],
        ),
      );

  @override
  Future<Result<ChatContext>> chatContext(String chatId) async {
    final c = _snap.chats[chatId];
    if (c == null) return Err(NotFoundFailure('chat $chatId'));
    return Ok(ChatContext(chat: c, messages: const [ChatMessage(role: 'user', text: 'hello'), ChatMessage(role: 'assistant', text: 'hi there')]));
  }

  @override
  Future<Result<TargetSuggestions>> targetSuggestions(String prompt) async {
    suggestionPrompts.add(prompt);
    return Ok(suggestions);
  }

  @override
  Future<Result<List<int>>> artifactBytes(String id) async => const Ok([]);

  @override
  Future<Result<String>> artifactLink(String id) async => Ok('http://hub/link/$id');

  @override
  Future<Result<void>> deleteArtifact(String id) async => const Ok(null);

  @override
  Future<Result<void>> setArchived(String sessionId, {required bool archived}) async {
    archivedCalls.add((sessionId, archived));
    return const Ok(null);
  }

  @override
  Future<Result<void>> decideApproval(String approvalId,
      {required bool allow, String message = '', Map<String, String> answers = const {}, int option = 0}) async {
    decided.add((approvalId, allow));
    answered.add(answers);
    options.add(option);
    return decideResult ?? const Ok(null);
  }

  @override
  Future<Result<void>> setMode(String sessionId, PermissionMode mode, {Duration? revertAfter}) async {
    modes.add((sessionId, mode, revertAfter));
    return const Ok(null);
  }

  @override
  Future<Result<ScreenSnapshot>> screen(String sessionId) async =>
      Ok(ScreenSnapshot(session: sessionId, text: screenText, captured: DateTime(2026)));

  @override
  Future<Result<void>> sendKeys(String sessionId, List<String> keys, {String text = ''}) async {
    keysSent.add((sessionId, keys, text));
    return const Ok(null);
  }

  @override
  Future<void> dispose() async => _hub.close();
}

class FakeSettingsRepository implements SettingsRepository {
  final outboxes = <String, List<OutboxEntry>>{};
  final knownHubs = <KnownHub>[];

  @override
  Future<List<KnownHub>> loadKnownHubs() async => [...knownHubs];

  @override
  Future<void> rememberHub(KnownHub hub) async {
    knownHubs
      ..removeWhere((h) => h.url == hub.url)
      ..insert(0, hub);
  }

  @override
  Future<void> forgetHub(String url) async => knownHubs.removeWhere((h) => h.url == url);

  @override
  Future<List<OutboxEntry>> loadOutbox(String session) async => outboxes[session] ?? const [];

  @override
  Future<void> saveOutbox(String session, List<OutboxEntry> entries) async => outboxes[session] = entries;

  HubConnection saved = const HubConnection(url: '', token: '');
  Appearance appearance = const Appearance();

  @override
  Future<Result<HubConnection>> loadConnection() async => Ok(saved);

  @override
  Future<Result<void>> saveConnection(HubConnection connection) async {
    saved = connection;
    return const Ok(null);
  }

  @override
  Future<Result<void>> clearConnection() async {
    saved = const HubConnection(url: '', token: '');
    return const Ok(null);
  }

  final drafts = <String, String>{};

  @override
  Future<String> loadDraft(String key) async => drafts[key] ?? '';

  @override
  Future<void> saveDraft(String key, String text) async => text.trim().isEmpty ? drafts.remove(key) : drafts[key] = text;

  @override
  Future<Appearance> loadAppearance() async => appearance;

  @override
  Future<Result<void>> saveAppearance(Appearance a) async {
    appearance = a;
    return const Ok(null);
  }
}

/// A socket whose events the test pushes by hand.
class FakeHubSocket implements HubSocket {
  final _events = StreamController<SocketEvent>.broadcast(sync: true);
  final subscribed = <(String, Int64)>[];
  final unsubscribed = <String>[];
  HubEndpoint? endpoint;

  void push(SocketEvent e) => _events.add(e);

  @override
  Stream<SocketEvent> get events => _events.stream;

  @override
  void connect(HubEndpoint endpoint) => this.endpoint = endpoint;

  @override
  void disconnect() => endpoint = null;

  @override
  void retryNow() {}

  @override
  void subscribe(String session, Int64 afterSeq) => subscribed.add((session, afterSeq));

  final presence = <bool>[];

  @override
  void setPresence({required bool active}) => presence.add(active);

  @override
  void unsubscribe(String session) => unsubscribed.add(session);

  var networkChanges = 0;

  @override
  void networkChanged() => networkChanges++;

  /// What [probe] answers.
  var alive = true;

  @override
  Future<bool> probe({Duration timeout = const Duration(seconds: 3)}) async => alive;

  @override
  Future<void> close() => _events.close();
}

const laptop = Node(name: 'laptop', online: true, os: 'windows', capabilities: ['android-sdk', 'flutter']);
const minipc = Node(name: 'minipc', online: true, os: 'linux');

Session session(String id,
        {String node = 'minipc', SessionState state = SessionState.ready, SessionHost host = SessionHost.tmux, String cwd = '/srv/app'}) =>
    Session(id: id, node: node, title: 'Session $id', state: state, host: host, cwd: cwd, updated: DateTime(2026, 10, 11));

HubSnapshot snapshotWith(List<Session> sessions, {List<Approval> approvals = const [], List<Node> nodes = const [laptop, minipc]}) =>
    HubSnapshot(
      status: ConnectionStatus.connected,
      nodes: {for (final n in nodes) n.name: n},
      sessions: {for (final s in sessions) s.id: s},
      approvals: {for (final a in approvals) a.id: a},
    );

/// Transfers that finish at once; the test reads what was asked for.
class FakeTransferRepository implements TransferRepository {
  final _changes = StreamController<Map<String, Transfer>>.broadcast();
  Map<String, Transfer> _now = const {};
  final uploads = <(LocalFile, String, String, bool)>[];
  final downloads = <Artifact>[];

  void emit(Transfer t) {
    _now = {..._now, t.id: t};
    _changes.add(_now);
  }

  @override
  Map<String, Transfer> get current => _now;

  @override
  Stream<Map<String, Transfer>> watch() async* {
    yield _now;
    yield* _changes.stream;
  }

  @override
  Future<Result<void>> download(Artifact artifact) async {
    downloads.add(artifact);
    emit(Transfer(id: artifact.id, kind: TransferKind.download, name: artifact.name, total: artifact.size, state: TransferState.running));
    return const Ok(null);
  }

  @override
  Future<Result<void>> pause(String id) async {
    if (_now[id] case final t?) emit(t.copyWith(state: TransferState.paused));
    return const Ok(null);
  }

  @override
  Future<Result<void>> resume(String id) async {
    if (_now[id] case final t?) emit(t.copyWith(state: TransferState.running));
    return const Ok(null);
  }

  @override
  Future<Result<void>> cancel(String id) async {
    if (_now[id] case final t?) emit(t.copyWith(state: TransferState.canceled));
    return const Ok(null);
  }

  @override
  void dismiss(String id) {
    _now = {..._now}..remove(id);
    _changes.add(_now);
  }

  @override
  Future<Result<Artifact>> upload(LocalFile file, {String session = '', String note = '', bool deliver = false}) async {
    uploads.add((file, session, note, deliver));
    return Ok(Artifact(id: 'art-${uploads.length}', name: file.name, size: file.size, session: session, note: note));
  }
}

/// An on-device cache that lives in memory.
class MemoryHubCache implements HubCache {
  final timelines = <String, pb.TimelinePage>{};
  pb.Welcome? state;

  @override
  Future<pb.TimelinePage?> readTimeline(String session) async => timelines[session]?.deepCopy();

  @override
  Future<void> writeTimeline(pb.TimelinePage page) async => timelines[page.session] = page.deepCopy();

  @override
  Future<void> removeTimeline(String session) async => timelines.remove(session);

  @override
  Future<pb.Welcome?> readState() async => state?.deepCopy();

  @override
  Future<void> writeState(pb.Welcome s) async => state = s.deepCopy();

  @override
  Future<void> clear() async {
    timelines.clear();
    state = null;
  }
}

extension SessionCopy on Session {
  Session copyWithId(String id) => Session(id: id, node: node, title: 'Session $id', state: state, host: host, cwd: cwd, updated: updated);
}

/// Updates that download at once; the test reads what was done.
class FakeUpdateRepository implements UpdateRepository {
  FakeUpdateRepository({this.platform = 'android', this.release});

  @override
  final String? platform;
  Release? release;
  Result<String> downloadResult = const Ok('/tmp/update.bin');
  final installed = <String>[];
  final notifications = <(String, String)>[];
  var skippedVersion = '';
  var notifiedVersion = '';

  @override
  Future<Result<Release?>> latest() async => Ok(release);

  @override
  Future<Result<String>> download(UpdateAsset asset, {void Function(int received, int total)? onProgress}) async {
    onProgress?.call(asset.size ~/ 2, asset.size);
    return downloadResult;
  }

  @override
  Future<Result<void>> install(String path) async {
    installed.add(path);
    return const Ok(null);
  }

  @override
  Future<String> skipped() async => skippedVersion;

  @override
  Future<void> skip(String version) async => skippedVersion = version;

  @override
  Future<String> notified() async => notifiedVersion;

  @override
  Future<void> setNotified(String version) async => notifiedVersion = version;

  @override
  Future<void> notify(String title, String body) async => notifications.add((title, body));
}

Release release(String version,
        {String minSupported = '',
        String minCoreVersion = '',
        String track = '',
        String notes = '- Faster chats.\n- Fixes.'}) => Release(
      version: version,
      notes: notes,
      minSupported: minSupported,
      minCoreVersion: minCoreVersion,
      track: track,
      assets: {
        'android': UpdateAsset(name: 'tether-$version.apk', url: '/api/v1/updates/files/$version/tether-$version.apk', sha256: 'ab', size: 100),
        'windows': UpdateAsset(name: 'tether-windows-$version.zip', url: '/api/v1/updates/files/$version/tether-windows-$version.zip', sha256: 'cd', size: 100),
      },
    );

/// Tailscale that does what the test says; nothing touches the real one.
class FakeTailscale implements TailscaleRepository {
  FakeTailscale({this.startable = true});

  final bool startable;
  var current = const TailscaleStatus(TailscaleState.running);
  var peerList = <TailnetPeer>[];

  @override
  Future<List<TailnetPeer>> peers() async => peerList;

  /// What [start] reports, in order.
  var steps = <TailscaleStatus>[];
  var checks = 0, starts = 0, opened = 0;

  @override
  bool get canStart => startable;

  @override
  Future<TailscaleStatus> status() async {
    checks++;
    return current;
  }

  @override
  Stream<TailscaleStatus> start() async* {
    starts++;
    for (final s in steps) {
      yield s;
    }
  }

  @override
  Future<void> openApp() async => opened++;

  var reconnects = 0;
  var reconnectWorks = true;

  @override
  Future<bool> reconnect() async {
    reconnects++;
    return reconnectWorks;
  }
}

/// Hubs by host; anything not listed does not answer.
class FakeHubProbe implements HubProbe {
  FakeHubProbe([Map<String, HubHello>? hubs]) : hubs = hubs ?? {};

  final Map<String, HubHello> hubs;
  final asked = <String>[];

  @override
  Future<HubHello?> hello(String host, {int port = 7420}) async {
    asked.add(host);
    return hubs[host];
  }
}

/// A background service that remembers what it was told.
class FakeNotifyDevice implements NotifyDevice {
  FakeNotifyDevice({this.canNotify = true});

  final bool canNotify;
  var allowed = false;
  var asked = 0;
  var active = false;
  var enabled = false;
  var token = '';
  var urls = <String>[];
  var kinds = <NotifyKind>{};
  var configures = 0;
  var state = const NotifyStatus();

  @override
  bool get available => canNotify;

  @override
  Future<void> configure({required bool enabled, required String token, required List<String> urls, required Set<NotifyKind> kinds}) async {
    configures++;
    this.enabled = enabled;
    this.token = token;
    this.urls = urls;
    this.kinds = kinds;
  }

  @override
  Future<void> setActive(bool active) async => this.active = active;

  @override
  Future<bool> permitted() async => allowed;

  @override
  Future<void> askPermission() async {
    asked++;
    allowed = true;
  }

  @override
  Future<NotifyStatus> status() async => state;
}

class FakeDesktopUpdater implements DesktopUpdater {
  FakeDesktopUpdater({this.available = false});

  @override
  final bool available;
  var starts = 0;
  var checks = 0;

  @override
  Future<void> start() async => starts++;

  @override
  Future<void> checkNow() async => checks++;
}


/// Rules and insights kept in memory.
class FakePromptDeskRepository implements PromptDeskRepository {
  FakePromptDeskRepository({List<Rule>? rules, this.stats = const InsightStats(), List<InsightReport>? reports})
      : rules_ = rules ?? [],
        reports_ = reports ?? [];

  final List<Rule> rules_;
  final List<InsightReport> reports_;
  InsightStats stats;
  final analyzed = <int>[];
  final drafted = <(String, String)>[];
  final statsAsked = <int>[];
  var _ids = 0;

  /// What the next analysis returns; the default is a running report.
  InsightReport Function()? onAnalyze;

  @override
  Future<Result<List<Rule>>> rules() async => Ok([...rules_]);

  @override
  Future<Result<Rule>> saveRule(Rule rule) async {
    final saved = Rule(
      id: rule.id.isEmpty ? 'r${++_ids}' : rule.id,
      name: rule.name.isEmpty ? rule.text : rule.name,
      text: rule.text,
      scope: rule.scope,
      node: rule.node,
      cwd: rule.cwd,
      on: rule.on,
    );
    final i = rules_.indexWhere((r) => r.id == saved.id);
    if (i < 0) {
      rules_.add(saved);
    } else {
      rules_[i] = saved;
    }
    return Ok(saved);
  }

  @override
  Future<Result<void>> deleteRule(String id) async {
    rules_.removeWhere((r) => r.id == id);
    return const Ok(null);
  }

  @override
  Future<Result<InsightStats>> insightStats({int days = 30}) async {
    statsAsked.add(days);
    return Ok(stats);
  }

  @override
  Future<Result<List<InsightReport>>> insightReports() async => Ok([...reports_]);

  @override
  Future<Result<InsightReport>> analyze({int days = 30}) async {
    analyzed.add(days);
    final r = onAnalyze?.call() ?? InsightReport(id: 'rep${analyzed.length}', session: 'sx', days: days, running: true);
    reports_.insert(0, r);
    return Ok(r);
  }

  @override
  Future<Result<String>> draftSkillFrom(String title, String idea) async {
    drafted.add((title, idea));
    return const Ok('draft-session');
  }
}
