import 'dart:convert';

import 'package:equatable/equatable.dart';

import 'package:flutter/material.dart' show ThemeMode;

import '../../core/version.dart';
import '../../gen/tether/v1/render.pb.dart' as render;
import 'jobs.dart';

export 'jobs.dart';

// The timeline's render types (items, Markdown blocks, tool cards) are the
// wire contract's own vocabulary and are used as domain value objects as-is;
// mapping that tree by hand would only duplicate the generated code.
export '../../gen/tether/v1/render.pb.dart'
    show TimelineItem, TimelineItem_Kind, Block, Block_Kind, Span, ToolCard, ToolCard_Detail, ToolOutput, Todo, Markdown;

enum ConnectionStatus { notConfigured, connecting, connected, offline, unauthorized }

class Node extends Equatable {
  const Node({
    required this.name,
    required this.online,
    this.os = '',
    this.hostname = '',
    this.claudeVersion = '',
    this.agentVersion = '',
    this.lastSeen,
    this.runningSessions = 0,
    this.ip = '',
    this.capabilities = const [],
    this.checks = const [],
    this.gpus = const [],
    this.memoryBytes = 0,
    this.cpus = 0,
    this.owner = '',
    this.grants = const [],
    this.slots = const [],
    this.catchingUp = false,
  });

  /// Connected, and still bringing the hub up to date after being away.
  final bool catchingUp;

  /// The machine's hardware, for placing work; 0 when not reported.
  final List<Gpu> gpus;
  final int memoryBytes, cpus;

  final String name;
  final bool online;

  /// The user whose machine it is; empty on a hub before users.
  final String owner;

  /// Who else may use it; only its owner is told.
  final List<DeviceGrant> grants;

  /// Booked blocks of time on this device, visible to everyone who can see it.
  final List<DeviceSlot> slots;
  final String os, hostname, claudeVersion, agentVersion;

  /// What the machine can build or run: "flutter", "android-sdk", "docker"...
  final List<String> capabilities;

  /// What the agent checked about the machine.
  final List<DoctorCheck> checks;

  /// Checks that failed, required ones first.
  List<DoctorCheck> get problems => [...checks.where((c) => !c.ok && c.required), ...checks.where((c) => !c.ok && !c.required)];

  bool get needsAttention => checks.any((c) => !c.ok && c.required);
  final DateTime? lastSeen;
  final int runningSessions;

  /// The address its agent connects from, as the hub saw it.
  final String ip;

  @override
  List<Object?> get props =>
      [name, online, os, hostname, claudeVersion, agentVersion, lastSeen, runningSessions, ip, capabilities, checks, gpus, memoryBytes, cpus, owner, grants, slots, catchingUp];
}

/// A person on the hub. The hub's owner is the first user and an admin.
class TeamUser extends Equatable {
  const TeamUser({required this.id, required this.name, this.role = 'member', this.created});

  final String id, name, role;
  final DateTime? created;

  bool get isAdmin => role == 'admin';

  @override
  List<Object?> get props => [id, name, role, created];
}

/// What a teammate may run on someone's device.
enum DeviceAccess {
  full('full', 'Full access', 'Claude sessions and jobs. Sessions run under your Claude Code login and spend your plan.'),
  jobs('jobs', 'Jobs only', 'Plain processes such as servers and training runs; no Claude sessions.');

  const DeviceAccess(this.wire, this.label, this.blurb);
  final String wire, label, blurb;

  static DeviceAccess? of(String wire) => values.where((a) => a.wire == wire).firstOrNull;
}

class DeviceGrant extends Equatable {
  const DeviceGrant({
    required this.user,
    required this.access,
    this.granted,
    this.startHour = 0,
    this.endHour = 0,
    this.days = '',
    this.timezone = '',
  });

  final String user;
  final DeviceAccess access;
  final DateTime? granted;
  final int startHour, endHour;

  /// Comma-separated weekdays ("mon,tue"), empty for every day.
  final String days;

  /// IANA time zone, empty for the device's local time.
  final String timezone;

  bool get allHours => startHour == endHour;

  /// Short form of the hours for a chip or a list row.
  String get windowLabel {
    final week = days.split(',').map((d) => d.trim()).where((d) => d.isNotEmpty).map((d) => d.length > 3 ? d.substring(0, 3) : d).join(', ');
    if (allHours) return week.isEmpty ? 'any time' : 'any time $week';
    final hours = '${startHour.toString().padLeft(2, '0')}:00–${endHour.toString().padLeft(2, '0')}:00';
    return week.isEmpty ? hours : '$hours $week';
  }

  @override
  List<Object?> get props => [user, access, granted, startHour, endHour, days, timezone];
}

/// A block of time reserved on a node for one user.
class DeviceSlot extends Equatable {
  const DeviceSlot({required this.id, required this.node, required this.user, required this.start, required this.end, this.notes = '', this.created});

  final String id, node, user, notes;
  final DateTime start, end;
  final DateTime? created;

  @override
  List<Object?> get props => [id, node, user, start, end, notes, created];
}

enum SessionState { idle, running, awaitingApproval, ready, terminalActive, error }

/// Where a session's live process runs; see docs/architecture/hosting.md.
enum SessionHost { none, headless, tmux, terminal }

enum TodoStatus { pending, inProgress, completed }

class TodoItem extends Equatable {
  const TodoItem({required this.content, required this.status, this.activeForm = ''});

  final String content;
  final TodoStatus status;
  final String activeForm;

  String get label => status == TodoStatus.inProgress && activeForm.isNotEmpty ? activeForm : content;

  @override
  List<Object?> get props => [content, status, activeForm];
}

class Session extends Equatable {
  const Session({
    required this.id,
    required this.node,
    this.title = '',
    this.cwd = '',
    this.gitBranch = '',
    this.created,
    this.updated,
    this.messageCount = 0,
    this.state = SessionState.idle,
    this.host = SessionHost.none,
    this.attachCommand = '',
    this.lastPrompt = '',
    this.claudeVersion = '',
    this.model = '',
    this.todos = const [],
    this.lastCostUsd = 0,
    this.error = '',
    this.terminalInput = false,
    this.archived = false,
    this.parent = '',
    this.forkPoint = '',
    this.lineage = '',
    this.scratch = false,
    this.global = false,
    this.permissionMode = '',
    this.modeRevert,
    this.modeRevertTo = '',
    this.backedUp,
    this.backedUpBytes = 0,
    this.owner = '',
  });

  /// The user who started it, or whose machine it was found on.
  final String owner;

  /// The hub's latest background backup of the transcript.
  final DateTime? backedUp;
  final int backedUpBytes;

  final String id, node, title, cwd, gitBranch;

  /// Claude Code's permission mode (default, acceptEdits, plan, auto); empty
  /// until known. Set for a while, it goes back to [modeRevertTo] at [modeRevert].
  final String permissionMode, modeRevertTo;
  final DateTime? modeRevert;
  final DateTime? created, updated;
  final int messageCount;
  final SessionState state;
  final SessionHost host;
  final String attachCommand, lastPrompt, claudeVersion, model;
  final List<TodoItem> todos;
  final double lastCostUsd;
  final String error;

  /// Open in your own terminal, but the agent can type into it (Windows).
  final bool terminalInput;

  /// The user marked it done; it stays out of "pick up" lists until it works again.
  final bool archived;

  /// The session this one split off from, the parent's last item at that
  /// moment, and how ("fork"; later "branch"). Empty for an original.
  final String parent, forkPoint, lineage;

  bool get isFork => parent.isNotEmpty;

  /// A hub session, in its own scratch folder on the hub's machine.
  final bool scratch;

  /// The hub keeps a copy of the transcript so it can be continued there.
  final bool global;

  String get displayTitle => title.isNotEmpty ? title : 'Untitled session';

  /// A Claude Code process is attached to it right now.
  bool get isLive => switch (state) {
        SessionState.running || SessionState.awaitingApproval || SessionState.ready || SessionState.terminalActive => true,
        _ => false,
      };

  /// Claude is in the middle of a turn.
  bool get isBusy => state == SessionState.running || state == SessionState.awaitingApproval;

  /// Messages from the app can reach it (it's not someone's open terminal).
  bool get acceptsInput =>
      !(state == SessionState.terminalActive ||
          host == SessionHost.terminal && state != SessionState.idle && !terminalInput);

  /// The agent hosts the live process, so it can be ended from the app.
  bool get canEnd => isLive && (host == SessionHost.tmux || host == SessionHost.headless);

  /// Claude can be interrupted wherever it runs, Windows terminals included.
  bool get canInterrupt => isBusy && (host != SessionHost.terminal || terminalInput);

  /// Has a terminal Tether can read and press keys in.
  bool get hasScreen => isLive && (host == SessionHost.tmux || (host == SessionHost.terminal && terminalInput));

  int get todosDone => todos.where((t) => t.status == TodoStatus.completed).length;
  TodoItem? get currentTodo => todos.where((t) => t.status == TodoStatus.inProgress).firstOrNull;

  @override
  List<Object?> get props => [
        id, node, title, cwd, gitBranch, created, updated, messageCount, state, host, attachCommand, //
        lastPrompt, claudeVersion, model, todos, lastCostUsd, error, terminalInput, archived, parent, forkPoint, lineage, scratch, global,
        permissionMode, modeRevert, modeRevertTo, backedUp, backedUpBytes, owner,
      ];
}

/// Claude Code's permission modes the app can switch between, as Shift+Tab
/// cycles them.
enum PermissionMode {
  normal('default', 'Ask first', 'Claude asks before editing files or running commands.'),
  acceptEdits('acceptEdits', 'Accept edits', 'File edits go ahead; commands still ask.'),
  plan('plan', 'Plan', 'Claude reads and plans, and changes nothing until you approve.'),
  auto('auto', 'Auto', 'Claude Code decides what needs asking.');

  const PermissionMode(this.wire, this.label, this.blurb);
  final String wire, label, blurb;

  static PermissionMode? of(String wire) => values.where((m) => m.wire == wire).firstOrNull;
}

enum ApprovalKind { tool, folderTrust, question, prompt }

/// One of the questions Claude asks with AskUserQuestion.
class Question extends Equatable {
  const Question({required this.question, this.header = '', this.options = const [], this.multiSelect = false});

  final String question, header;
  final List<QuestionOption> options;
  final bool multiSelect;

  @override
  List<Object?> get props => [question, header, options, multiSelect];
}

class QuestionOption extends Equatable {
  const QuestionOption({required this.label, this.description = ''});

  final String label, description;

  @override
  List<Object?> get props => [label, description];
}

class Approval extends Equatable {
  const Approval({
    required this.id,
    required this.session,
    required this.node,
    required this.kind,
    this.toolName = '',
    this.inputJson = '',
    this.description = '',
    this.created,
    this.preview,
    this.options = const [],
    this.selected = -1,
    this.screen = '',
  });

  final String id, session, node;
  final ApprovalKind kind;
  final String toolName, inputJson, description;
  final DateTime? created;

  /// A prompt's choices as on screen, the one the cursor is on, and the
  /// screen they were read from.
  final List<String> options;
  final int selected;
  final String screen;

  /// The tool call rendered as a card, for tool approvals.
  final render.ToolCard? preview;

  /// What Claude asks, for a question.
  List<Question> get questions {
    if (kind != ApprovalKind.question) return const [];
    try {
      final qs = (jsonDecode(inputJson) as Map<String, dynamic>)['questions'] as List<dynamic>? ?? const [];
      return [
        for (final q in qs.cast<Map<String, dynamic>>())
          Question(
            question: q['question'] as String? ?? '',
            header: q['header'] as String? ?? '',
            multiSelect: q['multiSelect'] as bool? ?? false,
            options: [
              for (final o in (q['options'] as List<dynamic>? ?? const []).cast<Map<String, dynamic>>())
                QuestionOption(label: o['label'] as String? ?? '', description: o['description'] as String? ?? ''),
            ],
          ),
      ];
    } on Object {
      return const [];
    }
  }

  @override
  List<Object?> get props => [id, session, node, kind, toolName, inputJson, description, created, options, selected, screen];
}

/// Everything the dashboard shows, as of now.
class HubSnapshot extends Equatable {
  const HubSnapshot({
    this.status = ConnectionStatus.notConfigured,
    this.nodes = const {},
    this.sessions = const {},
    this.approvals = const {},
    this.hubVersion = '',
    this.endpoint = '',
    this.lastError,
    this.preferences,
    this.notifyUrl = '',
    this.hubNode = '',
    this.deviceId = '',
    this.clientIp = '',
    this.artifacts = const {},
    this.chats = const {},
    this.update,
    this.retryAt,
    this.attempts = 0,
    this.projectInfos = const {},
    this.chatProjectIds = const {},
    this.projectsSupported = false,
    this.me,
    this.users = const {},
  });

  /// The user this app is signed in as; null on a hub before users.
  final TeamUser? me;

  /// Everyone on the hub, by id, for showing who owns what.
  final Map<String, TeamUser> users;

  /// A user's name, or '' when unknown.
  String userName(String id) => users[id]?.name ?? '';

  /// Whose machine a node is, when it is not this user's own: the name to
  /// show beside it, or '' for one's own.
  String ownerOf(String node) {
    final owner = nodes[node]?.owner ?? '';
    if (owner.isEmpty || me == null || owner == me!.id) return '';
    return userName(owner);
  }

  /// Projects made on the hub, by id; empty on a hub before projects.
  final Map<String, ProjectInfo> projectInfos;

  /// The project each filed chat is in; a chat not here is a one-off.
  final Map<String, String> chatProjectIds;

  /// The hub keeps projects; an older one answers 404 and the sidebar groups by folder.
  final bool projectsSupported;

  /// While offline: when the next connection attempt is due.
  final DateTime? retryAt;

  /// Attempts since the connection was last up.
  final int attempts;

  final ConnectionStatus status;
  final Map<String, Node> nodes;
  final Map<String, Session> sessions;
  final Map<String, Approval> approvals;
  final String hubVersion, endpoint;
  final String? lastError;

  /// App settings shared by every client; null until one has saved them.
  final Appearance? preferences;

  /// The hub's notification tunnel, which works without Tailscale; empty when it has none.
  final String notifyUrl;

  /// The node on the hub's own machine, where hub sessions run.
  final String hubNode;

  /// This app's paired device id; empty when it connects with the admin
  /// token or through a trusted tailnet.
  final String deviceId;

  /// The address this app connects to the hub from.
  final String clientIp;

  /// The node running on this app's own machine, if any (never on a phone).
  String get selfNode => clientIp.isEmpty ? '' : nodes.values.where((n) => n.ip == clientIp).firstOrNull?.name ?? '';

  /// Other machines' nodes: the ones a remote session would run on.
  List<Node> get otherNodes => [for (final n in sortedNodes) if (n.name != selfNode) n];

  /// Recent files in the hub's artifact store, by id.
  final Map<String, Artifact> artifacts;

  /// Conversations, by id; empty on a hub before 0.16.
  final Map<String, Chat> chats;

  /// The newest release the hub has; null when it has none or is older
  /// than 0.17.
  final Release? update;

  /// Whether the hub keeps chats; older ones only know sessions.
  bool get chatsSupported => hubVersion.isNotEmpty && !isOlderVersion(hubVersion, '0.16.0');

  /// Chats not archived, most recently active first.
  List<Chat> get recentChats => chats.values.where((c) => !c.archived).toList()..sort(compareChats);

  /// The chat a session belongs to, if any.
  Chat? chatOf(String session) => chats.values.where((c) => c.links.any((l) => l.session == session)).firstOrNull;

  /// The folder a chat works in, when it is a project: not a scratch folder,
  /// and not a home folder, where one-off questions run.
  ({String node, String cwd})? projectOf(Chat c) {
    final s = sessions[c.activeSession];
    if (c.target.scratch || (s?.scratch ?? false)) return null;
    final cwd = (s != null && s.cwd.isNotEmpty) ? s.cwd : c.target.cwd;
    final node = (s != null && s.node.isNotEmpty) ? s.node : c.target.node;
    if (node.isEmpty || !isProjectFolder(cwd)) return null;
    return (node: node, cwd: cwd);
  }

  /// Chats grouped by project folder, the project with the newest activity
  /// first. One-off chats, which have no project, are in none of them. A
  /// session in a project folder that no chat holds, one started in a terminal,
  /// is listed under its folder too, and makes the folder a project by itself.
  List<ChatProject> chatProjects({bool archived = false, bool Function(String node, String cwd)? skip, bool filedChats = true}) {
    final by = <String, List<Chat>>{};
    final loose = <String, List<Session>>{};
    final where = <String, ({String node, String cwd})>{};
    for (final c in chats.values) {
      if (c.archived != archived || !filedChats && projectInfoOf(c.id) != null) continue;
      final p = projectOf(c);
      if (p == null || (skip?.call(p.node, p.cwd) ?? false)) continue;
      final key = '${p.node}|${p.cwd}';
      where[key] = p;
      by.putIfAbsent(key, () => []).add(c);
    }
    for (final s in sessions.values) {
      if (!_looseSession(s, archived) || (skip?.call(s.node, s.cwd) ?? false)) continue;
      final key = '${s.node}|${s.cwd}';
      where[key] = (node: s.node, cwd: s.cwd);
      loose.putIfAbsent(key, () => []).add(s);
    }
    DateTime when(Chat c) => chatUpdated(c) ?? DateTime(0);
    final out = [
      for (final key in {...by.keys, ...loose.keys})
        ChatProject(
          node: where[key]!.node,
          cwd: where[key]!.cwd,
          chats: (by[key] ?? [])..sort((a, b) => when(b).compareTo(when(a))),
          sessions: (loose[key] ?? [])..sort(compareSessions),
        ),
    ]..sort((a, b) => (b.updated(this) ?? DateTime(0)).compareTo(a.updated(this) ?? DateTime(0)));
    return out;
  }

  bool _looseSession(Session s, bool archived) =>
      s.archived == archived && !s.scratch && s.node.isNotEmpty && isProjectFolder(s.cwd) && !_appFolder(s.cwd) && chatOf(s.id) == null;

  /// The project a chat is filed in, if it still exists.
  ProjectInfo? projectInfoOf(String chatId) => projectInfos[chatProjectIds[chatId]];

  /// A project made on the hub that has this folder.
  ProjectInfo? projectWithFolder(String node, String cwd) {
    final key = folderKey(node, cwd);
    return projectInfos.values.where((p) => p.folders.any((f) => f.key == key)).firstOrNull;
  }

  /// An approval or a question from the session is waiting on the user.
  bool needsYou(Session s) => s.state == SessionState.awaitingApproval || approvals.values.any((a) => a.session == s.id);

  /// What the sidebar lists: projects with their chats and the sessions each
  /// chat spawned, folders with work in them that are not a project yet, and
  /// one-off chats. A chat is in exactly one place; a spawned session is only
  /// under its chat. See docs/architecture/app.md#sidebar.
  SidebarTree sidebarTree() {
    final chatsOf = {for (final p in projectInfos.values) p.id: <ProjectChat>[]};
    final sessionsOf = {for (final p in projectInfos.values) p.id: <Session>[]};
    final oneOffs = <Chat>[];
    bool filed(String node, String cwd) => projectWithFolder(node, cwd) != null;
    for (final c in chats.values) {
      if (c.archived) continue;
      final p = projectInfoOf(c.id);
      if (p != null) {
        chatsOf[p.id]!.add(_projectChat(c));
        continue;
      }
      final f = projectOf(c);
      if (f == null || filed(f.node, f.cwd)) oneOffs.add(c);
    }
    for (final s in sessions.values) {
      if (!_looseSession(s, false)) continue;
      final p = projectWithFolder(s.node, s.cwd);
      if (p != null) sessionsOf[p.id]!.add(s);
    }
    DateTime when(Chat c) => chatUpdated(c) ?? DateTime(0);
    DateTime? latest(Iterable<DateTime?> times) => times.whereType<DateTime>().fold<DateTime?>(null, (a, b) => a == null || b.isAfter(a) ? b : a);
    final projects = [
      for (final p in projectInfos.values)
        ProjectGroup(
          info: p,
          chats: chatsOf[p.id]!..sort((a, b) => when(b.chat).compareTo(when(a.chat))),
          sessions: sessionsOf[p.id]!..sort(compareSessions),
          needsYou: chatsOf[p.id]!.any((c) => c.needsYou) || sessionsOf[p.id]!.any(needsYou),
          running: chatsOf[p.id]!.any((c) => c.running) || sessionsOf[p.id]!.any((s) => s.isBusy),
          updated: latest([p.created, for (final c in chatsOf[p.id]!) chatUpdated(c.chat), for (final s in sessionsOf[p.id]!) s.updated]),
        ),
    ]..sort((a, b) => (b.updated ?? DateTime(0)).compareTo(a.updated ?? DateTime(0)));
    return SidebarTree(projects: projects, unfiled: chatProjects(skip: filed, filedChats: false), oneOffs: oneOffs..sort(compareChats));
  }

  ProjectChat _projectChat(Chat c) {
    final spawned = [
      for (final l in c.links)
        if (l.role == 'started' && l.session != c.activeSession && sessions[l.session] != null) sessions[l.session]!,
    ]..sort(compareSessions);
    final all = [?sessions[c.activeSession], ...spawned];
    return ProjectChat(chat: c, spawned: spawned, needsYou: all.any(needsYou), running: all.any((s) => s.isBusy));
  }

  /// When a chat last moved: its own time or its active session's.
  DateTime? chatUpdated(Chat c) {
    final s = sessions[c.activeSession]?.updated;
    final u = c.updated;
    if (s == null) return u;
    if (u == null) return s;
    return s.isAfter(u) ? s : u;
  }

  int compareChats(Chat a, Chat b) => (chatUpdated(b) ?? DateTime(0)).compareTo(chatUpdated(a) ?? DateTime(0));

  /// Files linked to a tool call or message.
  List<Artifact> artifactsFor(String ref) => [for (final a in artifacts.values) if (a.ref == ref && a.ref.isNotEmpty) a];

  List<Artifact> get sortedArtifacts =>
      artifacts.values.toList()..sort((a, b) => (b.created ?? DateTime(0)).compareTo(a.created ?? DateTime(0)));

  bool get connected => status == ConnectionStatus.connected;

  List<Node> get sortedNodes =>
      nodes.values.toList()..sort((a, b) => a.online == b.online ? a.name.compareTo(b.name) : (a.online ? -1 : 1));

  List<Session> sessionsOf(String node) => sessions.values.where((s) => s.node == node).toList()..sort(compareSessions);

  /// Sessions that split off from [id], newest first.
  List<Session> childrenOf(String id) =>
      sessions.values.where((s) => s.parent == id).toList()..sort((a, b) => (b.created ?? DateTime(0)).compareTo(a.created ?? DateTime(0)));

  List<Session> get liveSessions => sessions.values.where((s) => s.isLive).toList()..sort(compareSessions);

  List<Approval> get sortedApprovals => approvals.values.toList()..sort(_byCreated);

  List<Approval> approvalsFor(String session) => approvals.values.where((a) => a.session == session).toList()..sort(_byCreated);

  /// Sessions grouped by the folder they ran in, most recently active first.
  /// Sessions marked done are left out unless [includeArchived].
  List<Project> projects({bool includeArchived = false}) {
    final byKey = <String, List<Session>>{};
    for (final s in sessions.values) {
      if (s.archived && !includeArchived && !s.isLive) continue;
      byKey.putIfAbsent(Project(node: s.node, cwd: s.cwd, sessions: const []).key, () => []).add(s);
    }
    final out = [
      for (final list in byKey.values) Project(node: list.first.node, cwd: list.first.cwd, sessions: list..sort(compareSessions)),
    ];
    return out..sort((a, b) => (b.updated ?? DateTime(0)).compareTo(a.updated ?? DateTime(0)));
  }

  /// Parent folders that hold the projects worked in on a node: likely
  /// workspace roots, best first. A folder qualifies with two or more
  /// projects in it, or with one that is worked in often (three sessions).
  /// Home folders, scratch and app-data folders are not projects, and a
  /// folder whose projects are all roots themselves (`projects` above
  /// `projects/personal`) is left out.
  List<String> suggestedRoots(String node, {int limit = 5}) {
    String norm(String p) => p.replaceAll('\\', '/').replaceAll(RegExp(r'/+$'), '');
    bool skip(String p) {
      final low = norm(p).toLowerCase();
      return low.contains('/.tether/') ||
          low.contains('/appdata/') ||
          RegExp(r'^([a-z]:)?/(users|home)/[^/]+$').hasMatch(low) ||
          low == '/root' ||
          !low.contains('/');
    }

    final uses = <String, int>{};
    final latest = <String, DateTime>{};
    for (final s in sessions.values) {
      if (s.node != node || s.cwd.isEmpty || skip(s.cwd)) continue;
      final f = norm(s.cwd);
      uses[f] = (uses[f] ?? 0) + 1;
      final t = s.updated ?? DateTime(0);
      if (t.isAfter(latest[f] ?? DateTime(0))) latest[f] = t;
    }
    final children = <String, Set<String>>{};
    for (final f in uses.keys) {
      final parent = f.substring(0, f.lastIndexOf('/'));
      if (!skip(parent)) children.putIfAbsent(parent, () => {}).add(f);
    }
    final candidates = {
      for (final e in children.entries)
        if (e.value.length >= 2 || uses[e.value.first]! >= 3) e.key,
    };
    final roots = [
      for (final p in candidates)
        if (!children[p]!.every(candidates.contains)) p,
    ];
    DateTime last(String p) => children[p]!.map((k) => latest[k]!).reduce((a, b) => a.isAfter(b) ? a : b);
    roots.sort((a, b) => children[a]!.length != children[b]!.length ? children[b]!.length.compareTo(children[a]!.length) : last(b).compareTo(last(a)));
    return roots.take(limit).toList();
  }

  /// Folders used recently on a node, newest first.
  List<String> recentFolders(String node) {
    final seen = <String>{};
    final list = sessions.values.where((s) => s.node == node && s.cwd.isNotEmpty).toList()
      ..sort((a, b) => (b.updated ?? DateTime(0)).compareTo(a.updated ?? DateTime(0)));
    return [for (final s in list) if (seen.add(s.cwd)) s.cwd];
  }

  HubSnapshot copyWith({
    ConnectionStatus? status,
    Map<String, Node>? nodes,
    Map<String, Session>? sessions,
    Map<String, Approval>? approvals,
    String? hubVersion,
    String? endpoint,
    String? Function()? lastError,
    Appearance? Function()? preferences,
    String? notifyUrl,
    String? hubNode,
    String? deviceId,
    String? clientIp,
    Map<String, Artifact>? artifacts,
    Map<String, Chat>? chats,
    Release? Function()? update,
    DateTime? Function()? retryAt,
    int? attempts,
    Map<String, ProjectInfo>? projectInfos,
    Map<String, String>? chatProjectIds,
    bool? projectsSupported,
    TeamUser? Function()? me,
    Map<String, TeamUser>? users,
  }) =>
      HubSnapshot(
        status: status ?? this.status,
        nodes: nodes ?? this.nodes,
        sessions: sessions ?? this.sessions,
        approvals: approvals ?? this.approvals,
        hubVersion: hubVersion ?? this.hubVersion,
        endpoint: endpoint ?? this.endpoint,
        lastError: lastError != null ? lastError() : this.lastError,
        preferences: preferences != null ? preferences() : this.preferences,
        notifyUrl: notifyUrl ?? this.notifyUrl,
        hubNode: hubNode ?? this.hubNode,
        deviceId: deviceId ?? this.deviceId,
        clientIp: clientIp ?? this.clientIp,
        artifacts: artifacts ?? this.artifacts,
        chats: chats ?? this.chats,
        update: update != null ? update() : this.update,
        retryAt: retryAt != null ? retryAt() : this.retryAt,
        attempts: attempts ?? this.attempts,
        projectInfos: projectInfos ?? this.projectInfos,
        chatProjectIds: chatProjectIds ?? this.chatProjectIds,
        projectsSupported: projectsSupported ?? this.projectsSupported,
        me: me != null ? me() : this.me,
        users: users ?? this.users,
      );

  @override
  List<Object?> get props => [status, nodes, sessions, approvals, hubVersion, endpoint, lastError, preferences, notifyUrl, hubNode, deviceId, clientIp, artifacts, chats, update, retryAt, attempts, projectInfos, chatProjectIds, projectsSupported, me, users];

  static int _byCreated(Approval a, Approval b) => (a.created ?? DateTime(0)).compareTo(b.created ?? DateTime(0));
}

/// Live sessions first, then most recently updated.
/// A folder on a node and the sessions that ran there.
class Project extends Equatable {
  const Project({required this.node, required this.cwd, required this.sessions});

  final String node, cwd;

  /// Live first, then newest.
  final List<Session> sessions;

  Session get latest => sessions.reduce((a, b) => (b.updated ?? DateTime(0)).isAfter(a.updated ?? DateTime(0)) ? b : a);
  DateTime? get updated => latest.updated;
  int get liveCount => sessions.where((s) => s.isLive).length;
  String get key => '$node|$cwd';

  @override
  List<Object?> get props => [node, cwd, sessions];
}

/// A folder on a node and the chats that work in it, newest first.
class ChatProject extends Equatable {
  const ChatProject({required this.node, required this.cwd, required this.chats, this.sessions = const []});

  final String node, cwd;
  final List<Chat> chats;

  /// Sessions in the folder that no chat holds, newest first.
  final List<Session> sessions;

  /// When anything in the project last moved.
  DateTime? updated(HubSnapshot hub) {
    final times = [for (final c in chats) hub.chatUpdated(c), for (final s in sessions) s.updated].whereType<DateTime>();
    return times.isEmpty ? null : times.reduce((a, b) => a.isAfter(b) ? a : b);
  }

  int get count => chats.length + sessions.length;

  String get key => '$node|$cwd';

  String get name {
    final parts = cwd.split(RegExp(r'[\\/]')).where((p) => p.isNotEmpty);
    return parts.isEmpty ? cwd : parts.last;
  }

  /// [name], with the device when another project in [all] has the same name.
  String labelAmong(Iterable<ChatProject> all) => all.any((p) => p.key != key && p.name == name) ? '$name · $node' : name;

  @override
  List<Object?> get props => [node, cwd, chats, sessions];
}

/// A project made on the hub: a name and its folders, one per device it is
/// worked on.
class ProjectInfo extends Equatable {
  const ProjectInfo({required this.id, required this.name, this.folders = const [], this.created});

  final String id, name;
  final List<ProjectFolder> folders;
  final DateTime? created;

  @override
  List<Object?> get props => [id, name, folders, created];
}

class ProjectFolder extends Equatable {
  const ProjectFolder({required this.node, required this.cwd});

  final String node, cwd;

  String get key => folderKey(node, cwd);

  @override
  List<Object?> get props => [node, cwd];
}

/// A folder on a node, the same however its path was written; matches the hub's normPath.
String folderKey(String node, String cwd) {
  var p = cwd.trim().replaceAll(r'\', '/');
  while (p.length > 1 && p.endsWith('/')) {
    p = p.substring(0, p.length - 1);
  }
  if (p.length > 1 && p[1] == ':') p = p.toLowerCase();
  return '$node|$p';
}

/// A chat in a project, the sessions it started, and whether any of them is
/// working or waiting on the user.
class ProjectChat extends Equatable {
  const ProjectChat({required this.chat, this.spawned = const [], this.needsYou = false, this.running = false});

  final Chat chat;
  final List<Session> spawned;
  final bool needsYou, running;

  @override
  List<Object?> get props => [chat, spawned, needsYou, running];
}

/// A project as the sidebar shows it: its chats, newest first, and the
/// sessions in its folders that no chat holds.
class ProjectGroup extends Equatable {
  const ProjectGroup({required this.info, this.chats = const [], this.sessions = const [], this.needsYou = false, this.running = false, this.updated});

  final ProjectInfo info;
  final List<ProjectChat> chats;
  final List<Session> sessions;
  final bool needsYou, running;
  final DateTime? updated;

  int get count => chats.length + sessions.length;

  @override
  List<Object?> get props => [info, chats, sessions, needsYou, running, updated];
}

class SidebarTree extends Equatable {
  const SidebarTree({this.projects = const [], this.unfiled = const [], this.oneOffs = const []});

  final List<ProjectGroup> projects;

  /// Folders with chats or sessions that are in no project.
  final List<ChatProject> unfiled;

  /// Chats in no project and no unfiled folder, newest first.
  final List<Chat> oneOffs;

  @override
  List<Object?> get props => [projects, unfiled, oneOffs];
}

bool _appFolder(String cwd) {
  final low = cwd.replaceAll(r'\', '/').toLowerCase();
  return low.contains('/.tether/') || low.contains('/appdata/');
}

final _homeFolder = RegExp(r'^(/home/[^/]+|/Users/[^/]+|/root|[A-Za-z]:[\\/]Users[\\/][^\\/]+)[\\/]*$');

/// Whether a folder is somewhere a project lives, rather than a home folder
/// or nothing at all.
bool isProjectFolder(String cwd) => cwd.trim().isNotEmpty && !_homeFolder.hasMatch(cwd.trim());

int compareSessions(Session a, Session b) {
  if (a.isLive != b.isLive) return a.isLive ? -1 : 1;
  return (b.updated ?? DateTime(0)).compareTo(a.updated ?? DateTime(0));
}

/// A session's timeline as of now.
class TimelineSnapshot extends Equatable {
  const TimelineSnapshot({required this.sessionId, this.items = const [], this.loading = true, this.version = 0});

  final String sessionId;

  /// Ordered for display.
  final List<render.TimelineItem> items;
  final bool loading;

  /// Bumped on every change, so equal-looking lists still rebuild.
  final int version;

  @override
  List<Object?> get props => [sessionId, loading, version];
}

class HubConnection extends Equatable {
  const HubConnection({required this.url, required this.token, this.fingerprint = '', this.viaTailnet = false});

  final String url, token;

  /// SHA-256 of the hub's self-signed certificate, learnt when pairing.
  final String fingerprint;

  /// No token: the hub trusts this machine because it's the owner's on the
  /// tailnet.
  final bool viaTailnet;

  bool get isComplete => url.isNotEmpty && (token.isNotEmpty || viaTailnet);

  @override
  List<Object?> get props => [url, token, fingerprint, viaTailnet];
}

/// How the app looks: light or dark, which theme, and an optional accent.
class Appearance extends Equatable {
  const Appearance({this.mode = ThemeMode.dark, this.palette = 'tether', this.accent});

  final ThemeMode mode;
  final String palette;

  /// ARGB; null keeps the theme's own accent.
  final int? accent;

  Appearance copyWith({ThemeMode? mode, String? palette, int? Function()? accent}) =>
      Appearance(mode: mode ?? this.mode, palette: palette ?? this.palette, accent: accent == null ? this.accent : accent());

  @override
  List<Object?> get props => [mode, palette, accent];
}

/// A one-time pairing code, and the link a QR code carries to another device.
class PairingInvite extends Equatable {
  const PairingInvite({required this.code, required this.expires, required this.hubUrl, this.fingerprint = ''});

  final String code, hubUrl, fingerprint;
  final DateTime expires;

  String get link => Uri(scheme: 'tether', host: 'pair', queryParameters: {
        'hub': hubUrl,
        'code': code,
        if (fingerprint.isNotEmpty) 'fp': fingerprint,
      }).toString();

  @override
  List<Object?> get props => [code, expires, hubUrl, fingerprint];
}

/// Tokens used, as Claude Code reports them per message.
class UsageTotals extends Equatable {
  const UsageTotals({this.input = 0, this.output = 0, this.cacheWrite = 0, this.cacheRead = 0, this.messages = 0});

  final int input, output, cacheWrite, cacheRead, messages;

  /// What counts toward a budget: cache reads are cheap and left out.
  int get counted => input + output + cacheWrite;

  @override
  List<Object?> get props => [input, output, cacheWrite, cacheRead, messages];
}

class NodeUsage extends Equatable {
  const NodeUsage({required this.node, this.window = const UsageTotals(), this.today = const UsageTotals(), this.week = const UsageTotals(), this.plan});

  final String node;

  /// The last 5 hours, since midnight, and the last 7 days.
  final UsageTotals window, today, week;

  /// The plan's limits as this machine's Claude login reports them.
  final PlanUsage? plan;

  @override
  List<Object?> get props => [node, window, today, week, plan];
}

/// One plan limit from Claude Code's /usage, e.g. "session" at 9%.
class PlanLimit extends Equatable {
  const PlanLimit({required this.label, required this.percent, this.resets = ''});

  final String label, resets;
  final int percent;

  @override
  List<Object?> get props => [label, percent, resets];
}

class PlanUsage extends Equatable {
  const PlanUsage({this.limits = const [], this.raw = '', this.checked, this.error = ''});

  final List<PlanLimit> limits;

  /// The command's output, shown when the limits couldn't be read from it.
  final String raw;
  final DateTime? checked;
  final String error;

  /// Machines on the same Claude account report the same limits, resetting
  /// at the same time give or take the minute each machine rounds to.
  bool sameAccountAs(PlanUsage other) {
    if (limits.isEmpty || limits.length != other.limits.length) return false;
    for (var i = 0; i < limits.length; i++) {
      final a = limits[i], b = other.limits[i];
      if (a.label != b.label) return false;
      final ta = _resetMinutes(a.resets), tb = _resetMinutes(b.resets);
      if (ta == null || tb == null ? a.resets != b.resets : (ta - tb).abs() > 5) return false;
    }
    return true;
  }

  // "Oct 12, 3:19am (Asia/Kolkata)" as minutes, enough to compare two resets.
  static int? _resetMinutes(String resets) {
    final m = RegExp(r'(\w{3}) (\d+), (\d+):(\d+)\s*(am|pm)', caseSensitive: false).firstMatch(resets);
    if (m == null) return null;
    const months = ['jan', 'feb', 'mar', 'apr', 'may', 'jun', 'jul', 'aug', 'sep', 'oct', 'nov', 'dec'];
    final month = months.indexOf(m.group(1)!.toLowerCase());
    final hour = int.parse(m.group(3)!) % 12 + (m.group(5)!.toLowerCase() == 'pm' ? 12 : 0);
    return ((month * 31 + int.parse(m.group(2)!)) * 24 + hour) * 60 + int.parse(m.group(4)!);
  }

  @override
  List<Object?> get props => [limits, raw, checked, error];
}

class SessionUsage extends Equatable {
  const SessionUsage({required this.session, required this.total, this.last});

  final String session;
  final UsageTotals total;
  final DateTime? last;

  @override
  List<Object?> get props => [session, total, last];
}

class UsageSummary extends Equatable {
  const UsageSummary({this.nodes = const [], this.sessions = const []});

  final List<NodeUsage> nodes;

  /// This week's sessions, most tokens first.
  final List<SessionUsage> sessions;

  @override
  List<Object?> get props => [nodes, sessions];
}

/// A machine on the hub's tailnet and what of Tether runs on it.
class TailnetDevice extends Equatable {
  const TailnetDevice({
    required this.name,
    this.hostname = '',
    this.os = '',
    this.online = false,
    this.ips = const [],
    this.isHub = false,
    this.node = '',
    this.clients = const [],
    this.lastSeen,
  });

  final String name, hostname, os;
  final bool online;
  final List<String> ips;

  /// The hub's own machine.
  final bool isHub;

  /// The Tether node connected from it, if any.
  final String node;

  /// Apps connected from it.
  final List<String> clients;
  final DateTime? lastSeen;

  bool get runsTether => node.isNotEmpty || clients.isNotEmpty;

  @override
  List<Object?> get props => [name, hostname, os, online, ips, isHub, node, clients, lastSeen];
}

/// An app or agent paired with its own token.
class PairedDevice extends Equatable {
  const PairedDevice({required this.id, required this.kind, required this.name, this.platform = '', this.created, this.lastSeen, this.user = ''});

  final String id, kind, name, platform;
  final DateTime? created, lastSeen;

  /// The user it belongs to.
  final String user;

  bool get isNode => kind == 'node';

  @override
  List<Object?> get props => [id, kind, name, platform, created, lastSeen, user];
}

class NewSessionRequest extends Equatable {
  const NewSessionRequest({
    required this.node,
    required this.prompt,
    this.cwd = '',
    this.model = '',
    this.permissionMode = '',
    this.createCwd = false,
    this.scratch = false,
    this.attachments = const [],
  });

  final String node, prompt, cwd, model, permissionMode;

  /// Create [cwd] first: a new project folder in a workspace root.
  final bool createCwd;

  /// A hub session: on the hub's machine, in a scratch folder.
  final bool scratch;

  /// Artifact ids to hand to the session.
  final List<String> attachments;

  @override
  List<Object?> get props => [node, prompt, cwd, model, permissionMode, createCwd, scratch, attachments];
}

/// A file in the hub's central artifact store.
/// A folder on a device the hub keeps copies of; see docs/plans/plan.md#codebases-on-the-hub.
class Codebase extends Equatable {
  const Codebase({
    required this.id,
    required this.node,
    required this.path,
    required this.name,
    this.gitRemote = '',
    this.gitBranch = '',
    this.lastSnapshot,
    this.files = 0,
    this.bytes = 0,
    this.env = const [],
    this.error = '',
  });

  final String id, node, path, name, gitRemote, gitBranch;

  /// When the hub last took a copy; null if it never has.
  final DateTime? lastSnapshot;
  final int files, bytes;

  /// .env files in the hub's vault: names only, never values.
  final List<EnvFileInfo> env;

  /// Why the last snapshot failed, if it did.
  final String error;

  @override
  List<Object?> get props => [id, node, path, name, gitRemote, gitBranch, lastSnapshot, files, bytes, env, error];
}

class EnvFileInfo extends Equatable {
  const EnvFileInfo({required this.path, this.keys = const []});

  /// Where it goes in the codebase, e.g. "server/.env".
  final String path;
  final List<String> keys;

  @override
  List<Object?> get props => [path, keys];
}

/// A small site a session made, hosted by the hub; see docs/plans/plan.md#generated-pages.
class HostedPage extends Equatable {
  const HostedPage({required this.session, required this.name, this.files = 0, this.size = 0, this.updated, this.url = ''});

  final String session, name;
  final int files, size;
  final DateTime? updated;

  /// A link to it that works in any browser until it expires.
  final String url;

  @override
  List<Object?> get props => [session, name, files, size, updated, url];
}

class Artifact extends Equatable {
  const Artifact({
    required this.id,
    required this.name,
    this.mime = '',
    this.size = 0,
    this.session = '',
    this.node = '',
    this.origin = '',
    this.path = '',
    this.ref = '',
    this.created,
    this.sha256 = '',
    this.note = '',
  });

  final String id, name, mime, session, node, origin, path, sha256, note;

  /// The tool call or message it belongs to.
  final String ref;
  final int size;
  final DateTime? created;

  bool get isImage => mime.startsWith('image/') && mime != 'image/svg+xml';
  bool get isText => mime.startsWith('text/') || mime.contains('json') || name.endsWith('.md');
  bool get isMedia => mime.startsWith('audio/') || mime.startsWith('video/');
  bool get isData =>
      mime == 'text/csv' || mime.contains('spreadsheet') || mime.contains('excel') || mime.contains('json') || name.endsWith('.parquet');

  /// Small enough to show inside the app; anything bigger is downloaded.
  bool get previewable => size <= 20 * 1024 * 1024;

  @override
  List<Object?> get props => [id, name, mime, size, session, node, origin, path, ref, created, sha256, note];
}

enum TransferKind { download, upload }

enum TransferState { queued, preparing, running, paused, verifying, done, failed, canceled }

/// A file on its way to or from the hub. Downloads are keyed by artifact
/// id, uploads by a local id until the hub gives them one.
class Transfer extends Equatable {
  const Transfer({
    required this.id,
    required this.kind,
    required this.name,
    this.state = TransferState.queued,
    this.bytes = 0,
    this.total = 0,
    this.speed = 0,
    this.session = '',
    this.error = '',
    this.savedTo = '',
    this.artifact,
  });

  final String id, name, session, error;
  final TransferKind kind;
  final TransferState state;
  final int bytes, total;

  /// Bytes per second, or 0 if unknown.
  final double speed;

  /// Where a finished download was saved.
  final String savedTo;

  /// What a finished upload became.
  final Artifact? artifact;

  double? get progress => total > 0 ? (bytes / total).clamp(0, 1).toDouble() : null;
  bool get active => state == TransferState.queued || state == TransferState.preparing || state == TransferState.running || state == TransferState.verifying;
  bool get finished => state == TransferState.done || state == TransferState.failed || state == TransferState.canceled;

  Transfer copyWith({TransferState? state, int? bytes, int? total, double? speed, String? error, String? savedTo, Artifact? artifact}) => Transfer(
        id: id,
        kind: kind,
        name: name,
        session: session,
        state: state ?? this.state,
        bytes: bytes ?? this.bytes,
        total: total ?? this.total,
        speed: speed ?? this.speed,
        error: error ?? this.error,
        savedTo: savedTo ?? this.savedTo,
        artifact: artifact ?? this.artifact,
      );

  @override
  List<Object?> get props => [id, kind, name, session, state, bytes, total, speed, error, savedTo, artifact];
}

/// A file picked on this device, read from disk rather than memory.
class LocalFile extends Equatable {
  const LocalFile({required this.path, required this.name, required this.size, this.uploadId = ''});

  final String path, name;
  final int size;

  /// Chosen when the file is attached and kept for every try, so the hub
  /// files a retried or resumed upload once.
  final String uploadId;

  @override
  List<Object?> get props => [path, name, size, uploadId];
}

/// A folder on a machine that new projects are created in.
class WorkspaceRoot extends Equatable {
  const WorkspaceRoot({required this.node, required this.path});

  final String node, path;

  @override
  List<Object?> get props => [node, path];
}

/// A session's terminal as text, read on its machine.
class ScreenSnapshot extends Equatable {
  const ScreenSnapshot({required this.session, this.text = '', this.captured, this.error = ''});

  final String session, text, error;
  final DateTime? captured;

  @override
  List<Object?> get props => [session, text, captured, error];
}

enum OutboxState { sending, sent, failed }

/// A message from this device that the session's timeline doesn't show yet.
/// It's kept on the device until it does, so a restart, a dropped send or a
/// message Claude Code holds in its queue can't lose it.
class OutboxEntry extends Equatable {
  const OutboxEntry({
    required this.id,
    required this.session,
    required this.text,
    required this.created,
    this.attachments = const [],
    this.files = const [],
    this.state = OutboxState.sending,
    this.sentAt,
    this.error = '',
  });

  /// Also the message's client id on the hub, which sends a repeat once.
  final String id, session, text, error;
  final List<String> attachments;

  /// Files still to upload; each moves to [attachments] once the hub has it.
  final List<LocalFile> files;
  final DateTime created;
  final OutboxState state;
  final DateTime? sentAt;

  /// Sent a while ago and still not in the timeline.
  bool unconfirmed(DateTime now, {bool sessionBusy = true}) =>
      state == OutboxState.sent && sentAt != null && now.difference(sentAt!) > (sessionBusy ? const Duration(minutes: 10) : const Duration(seconds: 45));

  OutboxEntry copyWith({OutboxState? state, DateTime? sentAt, String? error, List<String>? attachments, List<LocalFile>? files}) => OutboxEntry(
        id: id,
        session: session,
        text: text,
        created: created,
        attachments: attachments ?? this.attachments,
        files: files ?? this.files,
        state: state ?? this.state,
        sentAt: sentAt ?? this.sentAt,
        error: error ?? this.error,
      );

  @override
  List<Object?> get props => [id, session, text, attachments, files, created, state, sentAt, error];
}

/// An app connected to the hub right now.
class ConnectedClient extends Equatable {
  const ConnectedClient({required this.name, this.platform = '', this.appVersion = '', this.deviceId = '', this.ip = '', this.connected});

  final String name, platform, appVersion, deviceId, ip;
  final DateTime? connected;

  @override
  List<Object?> get props => [name, platform, appVersion, deviceId, ip, connected];
}

/// How a chat's target was chosen; see docs/architecture/chats.md#targets.
enum TargetMode {
  /// The hub matched it from the prompt and recent work.
  auto('auto'),

  /// The user picked it.
  manual('manual'),

  /// Claude works it out in a scratch folder.
  claude('claude');

  const TargetMode(this.wire);
  final String wire;

  static TargetMode fromWire(String s) => values.firstWhere((m) => m.wire == s, orElse: () => auto);
}

/// Where a chat's work runs.
class ChatTarget extends Equatable {
  const ChatTarget({this.mode = TargetMode.auto, this.node = '', this.cwd = '', this.scratch = false, this.detecting = false, this.reason = ''});

  const ChatTarget.scratch() : this(mode: TargetMode.manual, scratch: true);

  final TargetMode mode;
  final String node, cwd;

  /// A fresh scratch folder on the hub's machine.
  final bool scratch;

  /// Claude is still working it out.
  final bool detecting;
  final String reason;

  bool get isSet => scratch || node.isNotEmpty;

  @override
  List<Object?> get props => [mode, node, cwd, scratch, detecting, reason];
}

/// A session behind a chat, and why it's there: main, moved, fork,
/// started (by Claude) or linked (by hand).
class ChatLink extends Equatable {
  const ChatLink({required this.session, this.role = 'main', this.linked});

  final String session, role;
  final DateTime? linked;

  @override
  List<Object?> get props => [session, role, linked];
}

/// A conversation: what the user sees, with the sessions doing the work
/// behind it.
class Chat extends Equatable {
  const Chat({
    required this.id,
    this.title = '',
    this.titleByUser = false,
    this.created,
    this.updated,
    this.archived = false,
    this.target = const ChatTarget(),
    this.activeSession = '',
    this.links = const [],
    this.notify,
  });

  final String id, title;

  /// Whether finished turns notify. Null until someone decides: the hub then
  /// asks once, in the chat.
  final bool? notify;

  /// The user named it, so it isn't renamed automatically.
  final bool titleByUser;
  final DateTime? created, updated;
  final bool archived;
  final ChatTarget target;

  /// Where messages go now.
  final String activeSession;

  /// Oldest first, the active one included.
  final List<ChatLink> links;

  String get displayTitle => title.trim().isEmpty ? 'New chat' : title;

  @override
  List<Object?> get props => [id, title, titleByUser, created, updated, archived, target, activeSession, links, notify];
}

/// Whether a chat keeps its project folder in step on two devices, and how
/// that is going. A project's files (the .env and config the hub keeps for
/// it) are named by [repo], which is set even before the chat is remote.
class ChatRemote extends Equatable {
  const ChatRemote({this.on = false, this.repo = '', this.sourceNode = '', this.mirrorNode = '', this.state = '', this.error = '', this.synced});

  final bool on;
  final String repo;

  /// The device whose folder is pushed after each turn, and the one that follows.
  final String sourceNode, mirrorNode;

  /// pending, syncing, synced or failed.
  final String state, error;
  final DateTime? synced;

  bool get working => on && (state == 'syncing' || state == 'pending');
  bool get failed => on && state == 'failed';

  @override
  List<Object?> get props => [on, repo, sourceNode, mirrorNode, state, error, synced];
}

/// A file the hub keeps for a project, for the devices that run it: its
/// path and the names of the keys in it, never the values.
class ProjectFile extends Equatable {
  const ProjectFile({required this.path, this.keys = const [], this.updated});

  final String path;
  final List<String> keys;
  final DateTime? updated;

  @override
  List<Object?> get props => [path, keys, updated];
}

class NewChatRequest extends Equatable {
  const NewChatRequest({required this.prompt, this.target, this.attachments = const [], this.model = '', this.permissionMode = '', this.clientId = '', this.project = ''});

  final String prompt;

  /// Null leaves it to the hub (auto).
  final ChatTarget? target;
  final List<String> attachments;
  final String model, permissionMode, clientId;

  /// The project the chat goes in; empty for a one-off.
  final String project;

  @override
  List<Object?> get props => [prompt, target, attachments, model, permissionMode, clientId, project];
}

/// A folder a chat could run in, as the hub ranks it.
class TargetCandidate extends Equatable {
  const TargetCandidate({required this.node, required this.cwd, this.label = '', this.online = false, this.score = 0, this.reason = '', this.lastUsed});

  final String node, cwd, label, reason;
  final bool online;

  /// Higher is a better match for the prompt; 0 means no clue from it.
  final double score;
  final DateTime? lastUsed;

  @override
  List<Object?> get props => [node, cwd, label, online, score, reason, lastUsed];
}

class TargetSuggestions extends Equatable {
  const TargetSuggestions({this.candidates = const [], this.pick});

  /// Best match first, then most recently used.
  final List<TargetCandidate> candidates;

  /// What auto would pick; null when it would hand over to Claude.
  final TargetCandidate? pick;

  @override
  List<Object?> get props => [candidates, pick];
}

/// One message of a chat's stored context.
class ChatMessage extends Equatable {
  const ChatMessage({required this.role, required this.text, this.session = '', this.itemId = '', this.at});

  /// "user" or "assistant".
  final String role, text, session, itemId;
  final DateTime? at;

  @override
  List<Object?> get props => [role, text, session, itemId, at];
}

/// Everything said in a chat across its sessions, plus what the hub's
/// post-processing made of it (notes by kind, e.g. "title").
class ChatContext extends Equatable {
  const ChatContext({required this.chat, this.messages = const [], this.notes = const {}});

  final Chat chat;
  final List<ChatMessage> messages;
  final Map<String, String> notes;

  /// The conversation as Markdown, for copying.
  String get markdown => [
        '# ${chat.displayTitle}',
        for (final m in messages) '**${m.role == 'user' ? 'You' : 'Claude'}:** ${m.text}',
      ].join('\n\n');

  @override
  List<Object?> get props => [chat, messages, notes];
}

/// Where a chat stood at the end of its last turn: what was asked, the
/// first lines of the reply, and the to-dos not done. Made by the hub
/// without a model.
class ChatRecap extends Equatable {
  const ChatRecap({this.asked = '', this.done = '', this.open = const [], this.prompt = 0, this.at});

  final String asked, done;
  final List<String> open;

  /// How many prompts the chat had then.
  final int prompt;
  final DateTime? at;

  @override
  List<Object?> get props => [asked, done, open, prompt, at];
}

/// One of the user's prompts in a chat, the [n]th, that a rewind can go back to.
class ChatPrompt extends Equatable {
  const ChatPrompt({required this.itemId, required this.n, required this.text, this.session = '', this.at});

  final String itemId, text, session;
  final int n;
  final DateTime? at;

  @override
  List<Object?> get props => [itemId, n, text, session, at];
}

/// A rewind: session [to] took over from [from] at prompt [prompt].
class ChatRewind extends Equatable {
  const ChatRewind({required this.from, required this.to, required this.prompt, this.at});

  final String from, to;
  final int prompt;
  final DateTime? at;

  @override
  List<Object?> get props => [from, to, prompt, at];
}

/// A standing rule that covers a chat.
class DeskRule extends Equatable {
  const DeskRule({required this.id, required this.name, required this.text, this.scope = 'all'});

  final String id, name, text, scope;

  @override
  List<Object?> get props => [id, name, text, scope];
}

/// What the chat page shows around its composer: the recap, how big the
/// context has grown, the rules that apply and what a rewind can go back to.
class ChatDesk extends Equatable {
  const ChatDesk({
    this.recap,
    this.tokens = 0,
    this.fromUsage = false,
    this.handoffAt = 150000,
    this.remind = false,
    this.rules = const [],
    this.rewinds = const [],
    this.prompts = const [],
  });

  final ChatRecap? recap;

  /// Tokens a resume of the active session would carry: from its last
  /// turn's usage when [fromUsage], else estimated from the saved text.
  final int tokens;
  final bool fromUsage;

  /// Past this, the app offers a handoff to a fresh session.
  final int handoffAt;

  /// Show the recap and the rules under the composer.
  final bool remind;
  final List<DeskRule> rules;
  final List<ChatRewind> rewinds;

  /// Oldest first, the newest 30.
  final List<ChatPrompt> prompts;

  bool get heavy => handoffAt > 0 && tokens >= handoffAt;

  @override
  List<Object?> get props => [recap, tokens, fromUsage, handoffAt, remind, rules, rewinds, prompts];
}

/// What a rewind or a handoff did: the session that carries on, and the
/// prompt to edit (a rewind) or the summary it was given (a handoff).
class CarryResult extends Equatable {
  const CarryResult({required this.session, this.text = '', this.prompt = 0, this.note = ''});

  final String session, text, note;
  final int prompt;

  @override
  List<Object?> get props => [session, text, prompt, note];
}

/// A file of a release, for one platform.
class UpdateAsset extends Equatable {
  const UpdateAsset({required this.name, required this.url, required this.sha256, this.size = 0});

  /// [url] is a path on the hub when the hub has the file, else a full URL.
  final String name, url, sha256;
  final int size;

  @override
  List<Object?> get props => [name, url, sha256, size];
}

/// The newest release the hub knows of; see docs/operations/releasing.md.
class Release extends Equatable {
  const Release({
    required this.version,
    this.notes = '',
    this.minSupported = '',
    this.minCoreVersion = '',
    this.track = '',
    this.published,
    this.assets = const {},
  });

  final String version;

  /// Markdown.
  final String notes;

  /// Apps older than this must update before they carry on.
  final String minSupported;

  /// The oldest hub/core this release can run against.
  final String minCoreVersion;

  /// "core" or "app"; empty on releases from before the tracks split.
  final String track;
  final DateTime? published;

  /// By platform: android, windows, agent-linux-amd64...
  final Map<String, UpdateAsset> assets;

  @override
  List<Object?> get props => [version, notes, minSupported, minCoreVersion, track, published, assets];
}

/// A step most runs of a routine take.
class RoutineStep extends Equatable {
  const RoutineStep({required this.key, required this.detail, this.mutating = false, this.share = 0});

  final String key, detail;

  /// It changes something rather than only looking.
  final bool mutating;

  /// The share of runs that take it, 0 to 1.
  final double share;

  @override
  List<Object?> get props => [key, detail, mutating, share];
}

/// Something asked again and again, found in the hub's history.
class Routine extends Equatable {
  const Routine({
    required this.example,
    this.requests = const [],
    this.runs = 0,
    this.sessions = 0,
    this.nodes = const [],
    this.cwds = const [],
    this.mutating = false,
    this.clean = 1,
    this.first,
    this.last,
    this.steps = const [],
  });

  final String example;

  /// The latest requests, to show how it's worded.
  final List<String> requests;
  final int runs, sessions;
  final List<String> nodes, cwds;
  final bool mutating;

  /// The share of runs with no failed step, 0 to 1.
  final double clean;
  final DateTime? first, last;
  final List<RoutineStep> steps;

  @override
  List<Object?> get props => [example, requests, runs, sessions, nodes, cwds, mutating, clean, first, last, steps];
}

class RoutineReport extends Equatable {
  const RoutineReport({this.sessions = 0, this.tasks = 0, this.routines = const []});

  /// How much history was read.
  final int sessions, tasks;
  final List<Routine> routines;

  @override
  List<Object?> get props => [sessions, tasks, routines];
}

/// What the owner decides about a skill.
enum SkillDecision { approve, dismiss, rollback }

/// A skill without its texts: a proposal waiting for approval, or one Claude can use.
class SkillInfo extends Equatable {
  const SkillInfo({
    required this.name,
    this.description = '',
    this.status = 'proposed',
    this.mutating = false,
    this.source = '',
    this.version = 1,
    this.updated,
  });

  final String name, description, status, source;

  /// A step changes something rather than only looking.
  final bool mutating;
  final int version;
  final DateTime? updated;

  bool get proposed => status == 'proposed';
  bool get active => status == 'active';

  @override
  List<Object?> get props => [name, description, status, mutating, source, version, updated];
}

/// One text of a skill, and why it changed.
class SkillVersion extends Equatable {
  const SkillVersion({required this.n, required this.text, this.note = '', this.by = '', this.at});

  final int n;

  /// The whole SKILL.md.
  final String text, note, by;
  final DateTime? at;

  @override
  List<Object?> get props => [n, text, note, by, at];
}

class SkillDetail extends Equatable {
  const SkillDetail({required this.info, this.versions = const []});

  final SkillInfo info;

  /// Oldest first.
  final List<SkillVersion> versions;

  SkillVersion? get latest => versions.lastOrNull;

  @override
  List<Object?> get props => [info, versions];
}

/// Where this device's Tailscale stands.
enum TailscaleState {
  /// Not looked at yet, or it can't be told.
  unknown,
  notInstalled,

  /// The Tailscale service or app isn't running.
  serviceStopped,

  /// Running but switched off.
  stopped,

  /// Needs the owner to sign in; [TailscaleStatus.loginUrl] is where.
  needsLogin,
  starting,
  running,

  /// This kind of device can't be checked (the app does nothing then).
  unsupported,
}

class TailscaleStatus extends Equatable {
  const TailscaleStatus(this.state, {this.loginUrl = '', this.message = ''});

  final TailscaleState state;

  /// The sign-in page, when [state] is [TailscaleState.needsLogin].
  final String loginUrl;

  /// What went wrong or what the owner has to do, in a sentence.
  final String message;

  bool get running => state == TailscaleState.running;

  @override
  List<Object?> get props => [state, loginUrl, message];
}

/// A hub this device has connected to before, remembered so it is offered
/// again without searching.
class KnownHub extends Equatable {
  const KnownHub({required this.url, required this.name, this.lastConnected});

  /// The hub's websocket address, as saved.
  final String url;
  final String name;
  final DateTime? lastConnected;

  @override
  List<Object?> get props => [url, name, lastConnected];
}

/// Another device on the tailnet, as Tailscale lists it.
class TailnetPeer extends Equatable {
  const TailnetPeer({required this.name, required this.ip, this.online = true, this.os = ''});

  final String name, ip, os;
  final bool online;

  @override
  List<Object?> get props => [name, ip, online, os];
}

/// What a Tether hub says about itself to anyone who asks.
class HubHello extends Equatable {
  const HubHello({required this.version, required this.trusted});

  final String version;

  /// The hub would let this device in without a token or code.
  final bool trusted;

  @override
  List<Object?> get props => [version, trusted];
}

/// A Tether hub found on the tailnet, or remembered.
class FoundHub extends Equatable {
  const FoundHub({required this.name, required this.url, this.version = '', this.trusted = false, this.known = false, this.reachable = true});

  final String name, url, version;
  final bool trusted, known;

  /// A remembered hub that did not answer just now.
  final bool reachable;

  @override
  List<Object?> get props => [name, url, version, trusted, known, reachable];
}

/// One thing an agent checked about its machine.
class DoctorCheck extends Equatable {
  const DoctorCheck({required this.id, required this.label, required this.ok, this.detail = '', this.required = false});

  final String id, label, detail;
  final bool ok, required;

  @override
  List<Object?> get props => [id, label, ok, detail, required];
}

/// What a device needs to be told things when the app is closed: a token that
/// opens only the hub's notifications, and the tunnel address if there is one.
class NotifyAccess extends Equatable {
  const NotifyAccess({required this.token, this.tunnel = ''});

  final String token, tunnel;

  @override
  List<Object?> get props => [token, tunnel];
}

/// The kinds of thing worth a notification.
enum NotifyKind { finished, approval, failed }

/// How notifications are set up on this device.
class NotifySettings extends Equatable {
  const NotifySettings({this.enabled = false, this.kinds = const {NotifyKind.finished, NotifyKind.approval, NotifyKind.failed}, this.installId = '', this.token = ''});

  final bool enabled;
  final Set<NotifyKind> kinds;

  /// Names this install to the hub, so two devices do not share a token.
  final String installId;
  final String token;

  NotifySettings copyWith({bool? enabled, Set<NotifyKind>? kinds, String? installId, String? token}) =>
      NotifySettings(enabled: enabled ?? this.enabled, kinds: kinds ?? this.kinds, installId: installId ?? this.installId, token: token ?? this.token);

  @override
  List<Object?> get props => [enabled, kinds.map((k) => k.name).toList()..sort(), installId, token];
}

/// What the background listener last saw.
class NotifyStatus extends Equatable {
  const NotifyStatus({this.running = false, this.lastOk, this.error = ''});

  final bool running;
  final DateTime? lastOk;
  final String error;

  @override
  List<Object?> get props => [running, lastOk, error];
}

