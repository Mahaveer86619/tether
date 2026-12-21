
import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import '../../core/error/failures.dart';
import '../../core/result.dart';
import '../entities/entities.dart';
import '../repositories/repositories.dart';

// Use cases are the only way the presentation layer touches repositories.
// Input rules live here so every screen applies them the same way.

class WatchHub {
  const WatchHub(this._hub);
  final HubRepository _hub;
  Stream<HubSnapshot> call() => _hub.watchHub();
  HubSnapshot get current => _hub.current;
}

class WatchTimeline {
  const WatchTimeline(this._hub);
  final HubRepository _hub;
  Stream<TimelineSnapshot> call(String sessionId) => _hub.watchTimeline(sessionId);
}

class RetryConnection {
  const RetryConnection(this._hub);
  final HubRepository _hub;
  void call() => _hub.retryNow();
}

class CreateSession {
  const CreateSession(this._hub);
  final HubRepository _hub;

  Future<Result<String>> call(NewSessionRequest r) async {
    if (r.node.isEmpty && !r.scratch) return const Err(ValidationFailure('Pick a device to run the session on.'));
    final prompt = r.prompt.trim();
    if (prompt.isEmpty) return const Err(ValidationFailure('Write a prompt to start with.'));
    final node = _hub.current.nodes[r.node];
    if (node != null && !node.online) return const Err(NodeOfflineFailure());
    return _hub.createSession(NewSessionRequest(
      node: r.node,
      prompt: prompt,
      cwd: r.cwd.trim(),
      model: r.model,
      permissionMode: r.permissionMode,
      createCwd: r.createCwd,
      scratch: r.scratch,
      attachments: r.attachments,
    ));
  }
}

class SetSessionGlobal {
  const SetSessionGlobal(this._hub);
  final HubRepository _hub;
  Future<Result<void>> call(String sessionId, {required bool global}) => _hub.setGlobal(sessionId, global: global);
}

class ContinueOnHub {
  const ContinueOnHub(this._hub);
  final HubRepository _hub;

  Future<Result<String>> call(String sessionId, String text) async {
    if (text.trim().isEmpty) return const Err(ValidationFailure('Write the first message for the hub to continue with.'));
    return _hub.continueOnHub(sessionId, text.trim());
  }
}

/// Chats: start one, name it, choose where it works, read what was said.
class Chats {
  const Chats(this._hub);
  final HubRepository _hub;

  bool get supported => _hub.current.chatsSupported;

  /// Starts a chat. On a hub before chats, starts a plain session at the
  /// target instead and returns null with its id.
  Future<Result<(Chat?, String)>> start(NewChatRequest r) async {
    final prompt = r.prompt.trim();
    if (prompt.isEmpty && r.attachments.isEmpty) return const Err(ValidationFailure('Write a message to start with.'));
    final text = SendMessage.wording(prompt);
    final t = r.target;
    if (t != null && t.node.isNotEmpty) {
      final node = _hub.current.nodes[t.node];
      if (node != null && !node.online) return const Err(NodeOfflineFailure());
    }
    if (!supported) {
      if (t == null || !t.isSet) {
        if (_hub.current.hubNode.isEmpty) return const Err(ValidationFailure('This hub is too old to pick a folder for you. Choose a device and folder.'));
      }
      final created = await _hub.createSession(NewSessionRequest(
        node: t?.scratch ?? true ? '' : t!.node,
        cwd: t?.cwd ?? '',
        scratch: t == null || !t.isSet || t.scratch,
        prompt: text,
        model: r.model,
        permissionMode: r.permissionMode,
        attachments: r.attachments,
      ));
      return created.map((id) => (null, id));
    }
    final made = await _hub.createChat(NewChatRequest(
      prompt: text,
      target: t,
      attachments: r.attachments,
      model: r.model,
      permissionMode: r.permissionMode,
      clientId: r.clientId,
      project: _hub.current.projectsSupported ? r.project : '',
    ));
    return made.map((c) => (c, c.activeSession));
  }

  Future<Result<Chat>> forSession(String sessionId) => _hub.chatForSession(sessionId);

  /// Puts a session's chat in the project for its folder, making the chat
  /// and the project when there are none; returns the project.
  Future<Result<ProjectInfo>> addToProject(String sessionId) async {
    final s = _hub.current.sessions[sessionId];
    if (s == null) return const Err(NotFoundFailure('session'));
    final made = await _hub.chatForSession(sessionId);
    final Chat chat;
    switch (made) {
      case Err(:final failure):
        return Err(failure);
      case Ok(:final value):
        chat = value;
    }
    // An older hub has no projects: the chat lists under its folder.
    if (!_hub.current.projectsSupported) return Ok(ProjectInfo(id: '', name: ChatProject(node: s.node, cwd: s.cwd, chats: const []).name));
    final existing = _hub.current.projectWithFolder(s.node, s.cwd);
    if (existing == null) {
      final p = await _hub.createProject(folders: [ProjectFolder(node: s.node, cwd: s.cwd)]);
      if (p case Ok(:final value) when _hub.current.chatProjectIds[chat.id] != value.id) {
        final filed = await _hub.setChatProject(chat.id, value.id);
        if (filed case Err(:final failure)) return Err(failure);
      }
      return p;
    }
    return (await _hub.setChatProject(chat.id, existing.id)).map((_) => existing);
  }

  /// Makes a project of a folder; the chats in it go with it.
  Future<Result<ProjectInfo>> fileFolder(String node, String cwd) => _hub.createProject(folders: [ProjectFolder(node: node, cwd: cwd)]);

  Future<Result<ChatDesk>> desk(String chatId) => _hub.chatDesk(chatId);

  Future<Result<ChatDesk>> setRemind(String chatId, {required bool on}) => _hub.setChatRemind(chatId, on: on);

  Future<Result<CarryResult>> rewind(String chatId, ChatPrompt to) => _hub.rewindChat(chatId, to.itemId, session: to.session);

  Future<Result<CarryResult>> handoff(String chatId) => _hub.handoffChat(chatId);

  Future<Result<Chat>> rename(String chatId, String title) => _hub.renameChat(chatId, title.trim());

  Future<Result<Chat>> archive(String chatId, {bool archived = true}) => _hub.setChatArchived(chatId, archived: archived);

  Future<Result<Chat>> setNotify(String chatId, {required bool on}) => _hub.setChatNotify(chatId, on: on);

  Future<Result<void>> delete(String chatId) => _hub.deleteChat(chatId);

  Future<Result<String>> send(String chatId, String text, {List<String> attachments = const [], String clientId = ''}) async {
    if (text.trim().isEmpty && attachments.isEmpty) return const Err(ValidationFailure('Message is empty.'));
    return _hub.sendToChat(chatId, SendMessage.wording(text), attachments: attachments, clientId: clientId);
  }

  Future<Result<Chat>> retarget(String chatId, ChatTarget target, {bool move = true, String text = ''}) async {
    if (!target.isSet) return const Err(ValidationFailure('Pick a device and folder.'));
    final node = _hub.current.nodes[target.node];
    if (!target.scratch && node != null && !node.online) return const Err(NodeOfflineFailure());
    return _hub.setChatTarget(chatId, target, move: move, text: text.trim());
  }

  Future<Result<Chat>> unlink(String chatId, String sessionId) => _hub.linkSession(chatId, sessionId, unlink: true);

  Future<Result<ChatContext>> context(String chatId) => _hub.chatContext(chatId);

  Future<Result<TargetSuggestions>> suggestions(String prompt) => _hub.targetSuggestions(prompt.trim());
}

/// The artifact store: upload, fetch, share, delete.
class Artifacts {
  const Artifacts(this._hub);
  final HubRepository _hub;

  Future<Result<List<int>>> bytes(String id) => _hub.artifactBytes(id);
  Future<Result<String>> link(String id) => _hub.artifactLink(id);
  Future<Result<void>> delete(String id) => _hub.deleteArtifact(id);
  Future<Result<List<HostedPage>>> pages({String session = ''}) => _hub.pages(session: session);
}

/// Downloads to this device and uploads from it, with progress.
class Transfers {
  const Transfers(this._transfers);
  final TransferRepository _transfers;

  Stream<Map<String, Transfer>> watch() => _transfers.watch();
  Map<String, Transfer> get current => _transfers.current;
  Future<Result<void>> download(Artifact a) => _transfers.download(a);
  Future<Result<void>> pause(String id) => _transfers.pause(id);
  Future<Result<void>> resume(String id) => _transfers.resume(id);
  Future<Result<void>> cancel(String id) => _transfers.cancel(id);
  void dismiss(String id) => _transfers.dismiss(id);

  /// Uploads a file; with a [session] it's attached to it, and put in the
  /// session's folder right away unless it's going with a message.
  Future<Result<Artifact>> upload(LocalFile file, {String session = '', String note = '', bool forMessage = false}) =>
      _transfers.upload(file, session: session, note: note.trim(), deliver: session.isNotEmpty && !forMessage);
}

class SendMessage {
  const SendMessage(this._hub);
  final HubRepository _hub;

  /// Sends [text] to the session, or with [fork] to a new fork of it.
  /// Returns the id of the session that got the message.
  Future<Result<String>> call(String sessionId, String text, {bool fork = false, List<String> attachments = const [], String clientId = ''}) async {
    if (check(sessionId, text, fork: fork, attachments: attachments) case final f?) return Err(f);
    return _hub.sendMessage(sessionId, wording(text), fork: fork, attachments: attachments, clientId: clientId);
  }

  /// Why the message can't go, before anything is sent.
  Failure? check(String sessionId, String text, {bool fork = false, List<String> attachments = const []}) {
    if (text.trim().isEmpty && attachments.isEmpty) return const ValidationFailure('Message is empty.');
    final session = _hub.current.sessions[sessionId];
    if (session == null) return NotFoundFailure('session $sessionId');
    if (!fork && !session.acceptsInput) return const TerminalActiveFailure();
    return null;
  }

  /// The text as sent: files alone still need a sentence.
  static String wording(String text) => text.trim().isEmpty ? 'Have a look at the attached files.' : text.trim();
}

/// Messages from this device on their way into a session, kept on the
/// device until the timeline shows them (see [OutboxEntry]).
class Outbox {
  const Outbox(this._settings);
  final SettingsRepository _settings;

  /// A send the app was in the middle of when it closed may or may not have
  /// gone: it's offered for a retry, which the hub sends at most once.
  Future<List<OutboxEntry>> load(String session) async => [
        for (final e in await _settings.loadOutbox(session))
          e.state == OutboxState.sending ? e.copyWith(state: OutboxState.failed, error: 'The app closed while sending it.') : e,
      ];

  Future<void> save(String session, List<OutboxEntry> entries) => _settings.saveOutbox(session, entries);

  /// The entries the timeline doesn't show yet. A message counts as shown
  /// once a user item carries its client id or, from a hub that doesn't
  /// stamp ids, has its text among the latest messages.
  static List<OutboxEntry> pending(List<OutboxEntry> entries, List<TimelineItem> items) {
    final users = [
      for (final i in items)
        if (i.whichKind() == TimelineItem_Kind.user && !i.user.queued) i,
    ];
    final recent = users.length > 10 ? users.sublist(users.length - 10) : users;
    final claimed = <String>{};
    bool shown(OutboxEntry e) {
      if (e.state != OutboxState.sent) return false;
      for (final u in users) {
        if (u.user.clientId == e.id) return true;
      }
      for (final u in recent) {
        if (u.user.clientId.isEmpty && !claimed.contains(u.itemId) && sameMessage(SendMessage.wording(e.text), u.user.text)) {
          claimed.add(u.itemId);
          return true;
        }
      }
      return false;
    }

    return [for (final e in entries) if (!shown(e)) e];
  }

  /// Whether the hub already shows the entry as queued, so it needn't be
  /// shown twice.
  static bool queuedOnHub(OutboxEntry e, List<TimelineItem> items) => items.any((i) =>
      i.whichKind() == TimelineItem_Kind.user &&
      i.user.queued &&
      (i.user.clientId == e.id || sameMessage(SendMessage.wording(e.text), i.user.text)));

  /// The same message as sent and as the transcript has it: the agent adds
  /// the list of attached files, and pasting into a terminal can turn each
  /// CRLF into two newlines, so whitespace runs count as one.
  static bool sameMessage(String sent, String got) {
    String norm(String s) => s.trim().split(RegExp(r'\s+')).join(' ');
    final a = norm(sent), b = norm(got);
    return a == b || b.startsWith('$a Attached files');
  }
}

class InterruptSession {
  const InterruptSession(this._hub);
  final HubRepository _hub;
  Future<Result<void>> call(String sessionId) => _hub.interrupt(sessionId);
}

class EndSession {
  const EndSession(this._hub);
  final HubRepository _hub;

  Future<Result<void>> call(String sessionId) async {
    final s = _hub.current.sessions[sessionId];
    if (s != null && s.host == SessionHost.terminal) {
      return const Err(ValidationFailure('This session is open in your terminal. Interrupt it, or close it there.'));
    }
    return _hub.endSession(sessionId);
  }
}

class SetSessionArchived {
  const SetSessionArchived(this._hub);
  final HubRepository _hub;
  Future<Result<void>> call(String sessionId, {required bool archived}) => _hub.setArchived(sessionId, archived: archived);
}

class DecideApproval {
  const DecideApproval(this._hub);
  final HubRepository _hub;
  Future<Result<void>> call(String approvalId, {required bool allow, String message = '', Map<String, String> answers = const {}, int option = 0}) =>
      _hub.decideApproval(approvalId, allow: allow, message: message, answers: answers, option: option);
}

/// Tells the hub whether the app is in use, which is when it backs
/// sessions up.
class ReportPresence {
  const ReportPresence(this._hub);
  final HubRepository _hub;
  void call({required bool active}) => _hub.setActive(active: active);
}

class SetPermissionMode {
  const SetPermissionMode(this._hub);
  final HubRepository _hub;

  /// Switching to the mode a session is already in only clears a pending revert.
  Future<Result<void>> call(String sessionId, PermissionMode mode, {Duration? revertAfter}) {
    final session = _hub.current.sessions[sessionId];
    if (session == null) return Future.value(Err(NotFoundFailure('session $sessionId')));
    return _hub.setMode(sessionId, mode, revertAfter: revertAfter);
  }
}

/// A session's terminal: its screen and key presses, for dialogs Tether
/// can't turn into a card.
class TerminalControl {
  const TerminalControl(this._hub);
  final HubRepository _hub;

  Future<Result<ScreenSnapshot>> screen(String sessionId) => _hub.screen(sessionId);

  Future<Result<void>> press(String sessionId, List<String> keys, {String text = ''}) {
    if (keys.isEmpty && text.isEmpty) return Future.value(const Err(ValidationFailure('Nothing to send.')));
    return _hub.sendKeys(sessionId, keys, text: text);
  }
}

class LoadConnection {
  const LoadConnection(this._settings);
  final SettingsRepository _settings;
  Future<Result<HubConnection>> call() => _settings.loadConnection();
}

class SaveConnection {
  const SaveConnection(this._settings, this._hub);
  final SettingsRepository _settings;
  final HubRepository _hub;

  Future<Result<HubConnection>> call(String url, String token, {String fingerprint = ''}) async {
    final normalized = normalizeHubUrl(url);
    if (normalized == null) return const Err(ValidationFailure('Enter the hub address, e.g. 100.64.0.1 or ws://100.64.0.1:7420/ws.'));
    if (token.trim().isEmpty) return const Err(ValidationFailure('Enter the hub token.'));
    final conn = HubConnection(url: normalized, token: token.trim(), fingerprint: fingerprint);
    final saved = await _settings.saveConnection(conn);
    return saved.fold(Err.new, (_) {
      _hub.connect(conn);
      unawaited(_settings.rememberHub(KnownHub(url: normalized, name: hubNameOf(normalized), lastConnected: DateTime.now())));
      return Ok(conn);
    });
  }
}

/// Connects without a token, for a hub that trusts its owner's tailnet
/// machines (`-trust-tailnet`).
class ConnectOverTailnet {
  const ConnectOverTailnet(this._settings, this._hub);
  final SettingsRepository _settings;
  final HubRepository _hub;

  Future<Result<HubConnection>> call(String url, {String name = ''}) async {
    final normalized = normalizeHubUrl(url);
    if (normalized == null) return const Err(ValidationFailure('Enter the Tailscale name or address of the hub, e.g. minipc or 100.64.0.1.'));
    final conn = HubConnection(url: normalized, token: '', viaTailnet: true);
    final saved = await _settings.saveConnection(conn);
    return saved.fold(Err.new, (_) {
      _hub.connect(conn);
      unawaited(_settings.rememberHub(KnownHub(url: normalized, name: name.isEmpty ? hubNameOf(normalized) : name, lastConnected: DateTime.now())));
      return Ok(conn);
    });
  }
}

/// Pairs this device with a hub using a one-time code, then connects with
/// the device token it gets back.
class PairThisDevice {
  const PairThisDevice(this._save, this._hub, {required this.name, required this.platform});
  final SaveConnection _save;
  final HubRepository _hub;
  final String name, platform;

  Future<Result<HubConnection>> call(String url, String code, {String fingerprint = '', String userName = ''}) async {
    final normalized = normalizeHubUrl(url);
    if (normalized == null) return const Err(ValidationFailure('Enter the hub address, e.g. 100.64.0.1 or ws://100.64.0.1:7420/ws.'));
    if (code.trim().isEmpty) return const Err(ValidationFailure('Enter the pairing code.'));
    final token = await _hub.pair(url: normalized, code: code.trim(), fingerprint: fingerprint, name: name, platform: platform, userName: userName);
    return token.fold(Err.new, (t) => _save(normalized, t, fingerprint: fingerprint));
  }
}

class SharePreferences {
  const SharePreferences(this._hub);
  final HubRepository _hub;
  Future<Result<void>> call(Appearance appearance) => _hub.savePreferences(appearance);
}

class Codebases {
  const Codebases(this._hub);
  final HubRepository _hub;

  Future<Result<List<Codebase>>> list() => _hub.codebases();
  Future<Result<void>> snapshot(String id) => _hub.snapshotCodebase(id);
}

class LoadWorkspaces {
  const LoadWorkspaces(this._hub);
  final HubRepository _hub;
  Future<Result<List<WorkspaceRoot>>> call() => _hub.workspaces();
}

class SetWorkspaceRoot {
  const SetWorkspaceRoot(this._hub);
  final HubRepository _hub;

  Future<Result<List<WorkspaceRoot>>> call(String node, String path, {bool remove = false}) async {
    final p = path.trim().replaceAll(RegExp(r'[\\/]+$'), '');
    if (node.isEmpty || p.isEmpty) return const Err(ValidationFailure('Pick a device and enter a folder.'));
    return _hub.setWorkspaceRoot(WorkspaceRoot(node: node, path: p), remove: remove);
  }
}

/// A new project folder's full path, or null when the name isn't a plain
/// folder name.
String? projectPath(String root, String name, {required bool windows}) {
  final n = name.trim();
  if (n.isEmpty || n == '.' || n == '..' || n.contains(RegExp(r'[\\/:*?"<>|]'))) return null;
  final sep = windows ? '\\' : '/';
  return root.endsWith(sep) ? '$root$n' : '$root$sep$n';
}

class LoadUsage {
  const LoadUsage(this._hub);
  final HubRepository _hub;
  Future<Result<UsageSummary>> call() => _hub.usage();
}

class LoadRoutines {
  const LoadRoutines(this._hub);
  final HubRepository _hub;
  Future<Result<RoutineReport>> call({int days = 30, int runs = 3}) => _hub.routines(days: days, runs: runs);
}

/// A chat's project kept in step on another device, and the files the hub
/// keeps for it.
class RemoteProjects {
  const RemoteProjects(this._hub);
  final HubRepository _hub;
  Future<Result<ChatRemote>> status(String chatId) => _hub.chatRemote(chatId);
  Future<Result<void>> start(String chatId, {required String node, required bool allowSecrets}) => _hub.setChatRemote(chatId, on: true, node: node, allowSecrets: allowSecrets);
  Future<Result<void>> stop(String chatId) => _hub.setChatRemote(chatId, on: false);
  Future<Result<List<ProjectFile>>> files(String repo) => _hub.projectFiles(repo);
  Future<Result<void>> saveFile(String repo, String path, String content) => _hub.putProjectFile(repo, path, content);
  Future<Result<void>> removeFile(String repo, String path) => _hub.deleteProjectFile(repo, path);
}

/// The skills library: read it, decide on a proposal, go back a version, ask for a draft.
class Skills {
  const Skills(this._hub);
  final HubRepository _hub;
  Future<Result<List<SkillInfo>>> list() => _hub.skills();
  Future<Result<SkillDetail>> detail(String name) => _hub.skill(name);
  Future<Result<SkillInfo>> approve(String name) => _hub.decideSkill(name, decision: SkillDecision.approve);
  Future<Result<SkillInfo>> dismiss(String name) => _hub.decideSkill(name, decision: SkillDecision.dismiss);
  Future<Result<SkillInfo>> rollback(String name, int version) => _hub.decideSkill(name, decision: SkillDecision.rollback, version: version);
  Future<Result<String>> draft(String example) => _hub.draftSkill(example);
}

/// Brings Tailscale up in the background and says how it is going.
class EnsureTailscale {
  const EnsureTailscale(this._tailscale);
  final TailscaleRepository _tailscale;

  bool get canStart => _tailscale.canStart;
  Future<TailscaleStatus> check() => _tailscale.status();
  Stream<TailscaleStatus> start() => _tailscale.start();
  Future<void> openApp() => _tailscale.openApp();
}

/// What the connection doctor can look at and do: the live connection, the
/// network, Tailscale and the hub's machine.
class ConnectionHealth {
  const ConnectionHealth(this._hub, this._tailscale, this._probe, this._network);

  final HubRepository _hub;
  final TailscaleRepository _tailscale;
  final HubProbe _probe;
  final Future<bool> Function() _network;

  HubSnapshot get hub => _hub.current;
  Future<bool> alive(Duration timeout) => _hub.probe(timeout: timeout);
  void reconnectSocket() => _hub.retryNow();
  Future<bool> online() => _network();
  Future<TailscaleStatus> tailscale() => _tailscale.status();
  Stream<TailscaleStatus> startTailscale() => _tailscale.start();
  Future<bool> reconnectTailscale() => _tailscale.reconnect();
  Future<void> openTailscale() => _tailscale.openApp();

  /// Whether something on [host] answers as a Tether hub, without the live connection.
  Future<bool> hubAnswers(String host, int port) async => await _probe.hello(host, port: port) != null;
}

class ListClients {
  const ListClients(this._hub);
  final HubRepository _hub;
  Future<Result<List<ConnectedClient>>> call() => _hub.clients();
}

class LoadTailnet {
  const LoadTailnet(this._hub);
  final HubRepository _hub;
  Future<Result<List<TailnetDevice>>> call() => _hub.tailnet();
}

class CreatePairingInvite {
  const CreatePairingInvite(this._hub);
  final HubRepository _hub;
  Future<Result<PairingInvite>> call() => _hub.createPairingInvite();
}

class ListDevices {
  const ListDevices(this._hub);
  final HubRepository _hub;
  Future<Result<List<PairedDevice>>> call() => _hub.listDevices();
}

class RevokeDevice {
  const RevokeDevice(this._hub);
  final HubRepository _hub;
  Future<Result<void>> call(String id) => _hub.revokeDevice(id);
}

/// The people on the hub, inviting and removing them, and sharing devices
/// with them.
class ManageTeam {
  const ManageTeam(this._hub);
  final HubRepository _hub;
  Future<Result<List<TeamUser>>> users() => _hub.users();
  Future<Result<PairingInvite>> invite() => _hub.createTeamInvite();
  Future<Result<void>> remove(String id) => _hub.removeUser(id);
  Future<Result<void>> share(
    String node,
    String user,
    DeviceAccess access, {
    int startHour = 0,
    int endHour = 0,
    String days = '',
    String timezone = '',
  }) =>
      _hub.shareDevice(node, user, access, startHour: startHour, endHour: endHour, days: days, timezone: timezone);
  Future<Result<void>> unshare(String node, String user) => _hub.unshareDevice(node, user);
  Future<Result<List<DeviceSlot>>> slots(String node) => _hub.deviceSlots(node);
  Future<Result<DeviceSlot>> bookSlot(String node, String user, DateTime start, DateTime end, {String notes = ''}) =>
      _hub.bookSlot(node, user, start, end, notes: notes);
  Future<Result<void>> cancelSlot(String node, String slot) => _hub.cancelSlot(node, slot);
}

/// Unpairs this app: its token is revoked on the hub, then the hub address
/// and token are forgotten here, back to the connect screen.
class DisconnectThisDevice {
  const DisconnectThisDevice(this._settings, this._hub);
  final SettingsRepository _settings;
  final HubRepository _hub;

  Future<Result<void>> call() async {
    final id = _hub.current.deviceId;
    // Forget it here even if the hub can't be reached; it can still be revoked from another device.
    if (id.isNotEmpty) await _hub.revokeDevice(id);
    final cleared = await _settings.clearConnection();
    await _hub.disconnect();
    return cleared;
  }
}

/// Unsent message text per box (a session id, or "quick-start").
class Drafts {
  const Drafts(this._settings);
  final SettingsRepository _settings;
  Future<String> load(String key) => _settings.loadDraft(key);
  Future<void> save(String key, String text) => _settings.saveDraft(key, text);
}

class ThemeSettings {
  const ThemeSettings(this._settings);
  final SettingsRepository _settings;
  Future<Appearance> load() => _settings.loadAppearance();
  Future<Result<void>> save(Appearance appearance) => _settings.saveAppearance(appearance);
}

/// Accepts "100.64.0.1", "100.64.0.1:7420", "http://…" or a full ws:// URL;
/// returns null when it can't be a hub address.
/// A hub's name for a list: its host.
String hubNameOf(String url) => Uri.tryParse(url)?.host ?? url;

/// Finds the Tether hubs this device can connect to: the ones it has used
/// before, and (where the platform can list the tailnet) any that answer on
/// the other devices there. Most devices on a tailnet do not run Tether, so
/// each is asked and the silent ones are left out.
class FindHubs {
  const FindHubs(this._tailscale, this._probe, this._settings);

  final TailscaleRepository _tailscale;
  final HubProbe _probe;
  final SettingsRepository _settings;

  /// Whether this platform can search the tailnet at all.
  bool get canSearch => _tailscale.canStart;

  Future<List<FoundHub>> known() async => [
        for (final h in await _settings.loadKnownHubs()) FoundHub(name: h.name, url: h.url, known: true),
      ];

  /// Everything found, remembered hubs first. A remembered hub that does not
  /// answer is still listed, marked unreachable.
  Future<List<FoundHub>> call() async {
    final known = await _settings.loadKnownHubs();
    final byUrl = <String, FoundHub>{};
    final peers = (await _tailscale.peers()).where((p) => p.online).toList();

    final probes = <Future<void>>[];
    for (final p in peers) {
      probes.add(() async {
        final hello = await _probe.hello(p.ip);
        if (hello == null) return;
        final url = normalizeHubUrl(p.ip)!;
        byUrl[url] = FoundHub(name: p.name, url: url, version: hello.version, trusted: hello.trusted, known: known.any((k) => k.url == url));
      }());
    }
    for (final k in known) {
      if (peers.any((p) => normalizeHubUrl(p.ip) == k.url)) continue;
      probes.add(() async {
        final uri = Uri.tryParse(k.url);
        final hello = uri == null ? null : await _probe.hello(uri.host, port: uri.port);
        byUrl[k.url] = FoundHub(name: k.name, url: k.url, version: hello?.version ?? '', trusted: hello?.trusted ?? false, known: true, reachable: hello != null);
      }());
    }
    await Future.wait(probes);
    return byUrl.values.toList()
      ..sort((a, b) {
        if (a.known != b.known) return a.known ? -1 : 1;
        return a.name.compareTo(b.name);
      });
  }
}

String? normalizeHubUrl(String input) {
  var s = input.trim();
  if (s.isEmpty) return null;
  if (!s.contains('://')) s = 'ws://$s';
  final u = Uri.tryParse(s);
  if (u == null || u.host.isEmpty) return null;
  final scheme = switch (u.scheme) { 'http' || 'ws' => 'ws', 'https' || 'wss' => 'wss', _ => null };
  if (scheme == null) return null;
  // Uri hides a default port (":443" on https), so read what was typed.
  final typed = RegExp(r'^[a-z]+://[^/]*:(\d+)').firstMatch(s);
  return Uri(
    scheme: scheme,
    host: u.host,
    port: typed != null ? int.parse(typed.group(1)!) : (scheme == 'wss' ? 443 : 7420),
    path: u.path.isEmpty || u.path == '/' ? '/ws' : u.path,
  ).toString();
}

/// Reads a `tether://pair?hub=…&code=…&fp=…` link from a QR code.
({String url, String code, String fingerprint})? parsePairingLink(String text) {
  final u = Uri.tryParse(text.trim());
  if (u == null || u.scheme != 'tether' || u.host != 'pair') return null;
  final hub = u.queryParameters['hub'] ?? '', code = u.queryParameters['code'] ?? '';
  if (hub.isEmpty || code.isEmpty) return null;
  return (url: hub, code: code, fingerprint: u.queryParameters['fp'] ?? '');
}

/// Finding, fetching and installing a newer release of this app.
class AppUpdates {
  const AppUpdates(this._updates);
  final UpdateRepository _updates;

  String? get platform => _updates.platform;
  Future<Result<Release?>> latest() => _updates.latest();

  /// This platform's file in [r], if the release has one.
  UpdateAsset? assetFor(Release r) => platform == null ? null : r.assets[platform];

  Future<Result<String>> download(UpdateAsset a, {void Function(int received, int total)? onProgress}) => _updates.download(a, onProgress: onProgress);
  Future<Result<void>> install(String path) => _updates.install(path);
  Future<String> skipped() => _updates.skipped();
  Future<void> skip(String version) => _updates.skip(version);
  Future<String> notified() => _updates.notified();
  Future<void> setNotified(String version) => _updates.setNotified(version);
  Future<void> notify(String title, String body) => _updates.notify(title, body);
}

/// The hub's HTTP address for its websocket one: `ws://host:7420/ws` is
/// `http://host:7420`.
String? httpBaseOf(String wsUrl) {
  final u = Uri.tryParse(wsUrl);
  if (u == null || u.host.isEmpty) return null;
  return Uri(scheme: u.scheme == 'wss' || u.scheme == 'https' ? 'https' : 'http', host: u.host, port: u.hasPort ? u.port : null).toString();
}

/// Being told things with the app closed: whether it is on, for which kinds,
/// and the token the background service listens with. The settings live on
/// the device; the hub only issues the token.
class Notifications {
  Notifications(this._hub, this._settings, this._device);

  final HubRepository _hub;
  final SettingsRepository _settings;
  final NotifyDevice _device;

  static const _key = 'notifications';
  static final _rand = math.Random.secure();

  bool get available => _device.available;

  Future<NotifySettings> load() async {
    var s = const NotifySettings();
    final raw = await _settings.loadDraft(_key);
    if (raw.isNotEmpty) {
      try {
        final m = jsonDecode(raw) as Map<String, dynamic>;
        s = NotifySettings(
          enabled: m['enabled'] == true,
          kinds: {for (final k in m['kinds'] as List<dynamic>? ?? const []) ...NotifyKind.values.where((v) => v.name == k)},
          installId: m['installId'] as String? ?? '',
          token: m['token'] as String? ?? '',
        );
      } on FormatException {
        // Start again from the defaults.
      } on TypeError {
        // Same.
      }
    }
    if (s.installId.isEmpty) {
      s = s.copyWith(installId: List.generate(12, (_) => _rand.nextInt(256).toRadixString(16).padLeft(2, '0')).join());
      await save(s);
    }
    return s;
  }

  Future<void> save(NotifySettings s) => _settings.saveDraft(
        _key,
        jsonEncode({'enabled': s.enabled, 'kinds': [for (final k in s.kinds) k.name], 'installId': s.installId, 'token': s.token}),
      );

  /// Gives the background service what it needs: a token (asked for once and
  /// kept), and the addresses to listen at, the tailnet one first and the
  /// tunnel after it. Returns the settings with the token filled in.
  Future<Result<NotifySettings>> apply(NotifySettings s, {required String hubUrl, required String tunnel}) async {
    var token = s.token;
    if (s.enabled && token.isEmpty) {
      final got = await _hub.notifyAccess(s.installId);
      if (got.failureOrNull case final f?) return Err(f);
      token = got.valueOrNull!.token;
    }
    final base = httpBaseOf(hubUrl);
    await _device.configure(enabled: s.enabled, token: token, urls: [?base, if (tunnel.isNotEmpty) tunnel], kinds: s.kinds);
    final next = s.copyWith(token: token);
    await save(next);
    return Ok(next);
  }

  Future<Result<void>> test() => _hub.sendTestNotification();

  Future<bool> permitted() => _device.permitted();
  Future<void> askPermission() => _device.askPermission();
  Future<NotifyStatus> status() => _device.status();
  Future<void> appActive(bool active) => _device.setActive(active);
}

