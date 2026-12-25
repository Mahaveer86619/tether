// This is a generated file - do not edit.
//
// Generated from tether/v1/tether.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import 'render.pb.dart' as $0;
import 'tether.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'tether.pbenum.dart';

enum Frame_Body {
  clientHello,
  subscribe,
  unsubscribe,
  createSession,
  sendMessage,
  interruptSession,
  approvalDecision,
  stopSession,
  clientPresence,
  heartbeat,
  welcome,
  ack,
  error,
  nodeStatus,
  sessionInfo,
  timeline,
  approvalRequested,
  approvalResolved,
  sessionRemoved,
  preferences,
  artifactAdded,
  chat,
  updateAvailable,
  notifyEndpoint,
  job,
  agentHello,
  sessionIndex,
  rawEvents,
  usageReport,
  planUsage,
  screenSnapshot,
  modeResult,
  commandResult,
  historyChunk,
  historySynced,
  agentCommand,
  syncResult,
  jobReport,
  jobLog,
  execResult,
  fileResult,
  jobLogPage,
  notSet
}

/// Every WebSocket message is one Frame, encoded with protojson.
class Frame extends $pb.GeneratedMessage {
  factory Frame({
    $core.int? v,
    $core.String? id,
    $core.String? replyTo,
    $fixnum.Int64? seq,
    ClientHello? clientHello,
    Subscribe? subscribe,
    Unsubscribe? unsubscribe,
    CreateSession? createSession,
    SendMessage? sendMessage,
    InterruptSession? interruptSession,
    ApprovalDecision? approvalDecision,
    StopSession? stopSession,
    ClientPresence? clientPresence,
    Heartbeat? heartbeat,
    Welcome? welcome,
    Ack? ack,
    Error? error,
    NodeStatus? nodeStatus,
    SessionInfo? sessionInfo,
    TimelineUpdate? timeline,
    ApprovalRequest? approvalRequested,
    ApprovalResolved? approvalResolved,
    SessionRemoved? sessionRemoved,
    Preferences? preferences,
    Artifact? artifactAdded,
    Chat? chat,
    UpdateManifest? updateAvailable,
    NotifyEndpoint? notifyEndpoint,
    Job? job,
    AgentHello? agentHello,
    SessionIndex? sessionIndex,
    RawEvents? rawEvents,
    UsageReport? usageReport,
    PlanUsage? planUsage,
    ScreenSnapshot? screenSnapshot,
    ModeResult? modeResult,
    CommandResult? commandResult,
    HistoryChunk? historyChunk,
    HistorySynced? historySynced,
    AgentCommand? agentCommand,
    SyncResult? syncResult,
    JobReport? jobReport,
    JobLog? jobLog,
    ExecResult? execResult,
    FileResult? fileResult,
    JobLogPage? jobLogPage,
  }) {
    final result = Frame._();
    if (v != null) result.v = v;
    if (id != null) result.id = id;
    if (replyTo != null) result.replyTo = replyTo;
    if (seq != null) result.seq = seq;
    if (clientHello != null) result.clientHello = clientHello;
    if (subscribe != null) result.subscribe = subscribe;
    if (unsubscribe != null) result.unsubscribe = unsubscribe;
    if (createSession != null) result.createSession = createSession;
    if (sendMessage != null) result.sendMessage = sendMessage;
    if (interruptSession != null) result.interruptSession = interruptSession;
    if (approvalDecision != null) result.approvalDecision = approvalDecision;
    if (stopSession != null) result.stopSession = stopSession;
    if (clientPresence != null) result.clientPresence = clientPresence;
    if (heartbeat != null) result.heartbeat = heartbeat;
    if (welcome != null) result.welcome = welcome;
    if (ack != null) result.ack = ack;
    if (error != null) result.error = error;
    if (nodeStatus != null) result.nodeStatus = nodeStatus;
    if (sessionInfo != null) result.sessionInfo = sessionInfo;
    if (timeline != null) result.timeline = timeline;
    if (approvalRequested != null) result.approvalRequested = approvalRequested;
    if (approvalResolved != null) result.approvalResolved = approvalResolved;
    if (sessionRemoved != null) result.sessionRemoved = sessionRemoved;
    if (preferences != null) result.preferences = preferences;
    if (artifactAdded != null) result.artifactAdded = artifactAdded;
    if (chat != null) result.chat = chat;
    if (updateAvailable != null) result.updateAvailable = updateAvailable;
    if (notifyEndpoint != null) result.notifyEndpoint = notifyEndpoint;
    if (job != null) result.job = job;
    if (agentHello != null) result.agentHello = agentHello;
    if (sessionIndex != null) result.sessionIndex = sessionIndex;
    if (rawEvents != null) result.rawEvents = rawEvents;
    if (usageReport != null) result.usageReport = usageReport;
    if (planUsage != null) result.planUsage = planUsage;
    if (screenSnapshot != null) result.screenSnapshot = screenSnapshot;
    if (modeResult != null) result.modeResult = modeResult;
    if (commandResult != null) result.commandResult = commandResult;
    if (historyChunk != null) result.historyChunk = historyChunk;
    if (historySynced != null) result.historySynced = historySynced;
    if (agentCommand != null) result.agentCommand = agentCommand;
    if (syncResult != null) result.syncResult = syncResult;
    if (jobReport != null) result.jobReport = jobReport;
    if (jobLog != null) result.jobLog = jobLog;
    if (execResult != null) result.execResult = execResult;
    if (fileResult != null) result.fileResult = fileResult;
    if (jobLogPage != null) result.jobLogPage = jobLogPage;
    return result;
  }

  Frame._();

  factory Frame.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Frame()..mergeFromBuffer(data, registry);
  factory Frame.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Frame()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, Frame_Body> _Frame_BodyByTag = {
    10: Frame_Body.clientHello,
    11: Frame_Body.subscribe,
    12: Frame_Body.unsubscribe,
    13: Frame_Body.createSession,
    14: Frame_Body.sendMessage,
    15: Frame_Body.interruptSession,
    16: Frame_Body.approvalDecision,
    17: Frame_Body.stopSession,
    18: Frame_Body.clientPresence,
    19: Frame_Body.heartbeat,
    30: Frame_Body.welcome,
    31: Frame_Body.ack,
    32: Frame_Body.error,
    33: Frame_Body.nodeStatus,
    34: Frame_Body.sessionInfo,
    35: Frame_Body.timeline,
    36: Frame_Body.approvalRequested,
    37: Frame_Body.approvalResolved,
    38: Frame_Body.sessionRemoved,
    39: Frame_Body.preferences,
    40: Frame_Body.artifactAdded,
    41: Frame_Body.chat,
    42: Frame_Body.updateAvailable,
    43: Frame_Body.notifyEndpoint,
    44: Frame_Body.job,
    50: Frame_Body.agentHello,
    51: Frame_Body.sessionIndex,
    52: Frame_Body.rawEvents,
    53: Frame_Body.usageReport,
    54: Frame_Body.planUsage,
    55: Frame_Body.screenSnapshot,
    56: Frame_Body.modeResult,
    57: Frame_Body.commandResult,
    58: Frame_Body.historyChunk,
    59: Frame_Body.historySynced,
    60: Frame_Body.agentCommand,
    61: Frame_Body.syncResult,
    62: Frame_Body.jobReport,
    63: Frame_Body.jobLog,
    64: Frame_Body.execResult,
    65: Frame_Body.fileResult,
    66: Frame_Body.jobLogPage,
    0: Frame_Body.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Frame',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: Frame.$_createMessage)
    ..oo(0, [
      10,
      11,
      12,
      13,
      14,
      15,
      16,
      17,
      18,
      19,
      30,
      31,
      32,
      33,
      34,
      35,
      36,
      37,
      38,
      39,
      40,
      41,
      42,
      43,
      44,
      50,
      51,
      52,
      53,
      54,
      55,
      56,
      57,
      58,
      59,
      60,
      61,
      62,
      63,
      64,
      65,
      66
    ])
    ..aI(1, _omitFieldNames ? '' : 'v', fieldType: $pb.PbFieldType.OU3)
    ..aOS(2, _omitFieldNames ? '' : 'id')
    ..aOS(3, _omitFieldNames ? '' : 'replyTo')
    ..a<$fixnum.Int64>(4, _omitFieldNames ? '' : 'seq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<ClientHello>(10, _omitFieldNames ? '' : 'clientHello',
        subBuilder: ClientHello.$_createMessage)
    ..aOM<Subscribe>(11, _omitFieldNames ? '' : 'subscribe',
        subBuilder: Subscribe.$_createMessage)
    ..aOM<Unsubscribe>(12, _omitFieldNames ? '' : 'unsubscribe',
        subBuilder: Unsubscribe.$_createMessage)
    ..aOM<CreateSession>(13, _omitFieldNames ? '' : 'createSession',
        subBuilder: CreateSession.$_createMessage)
    ..aOM<SendMessage>(14, _omitFieldNames ? '' : 'sendMessage',
        subBuilder: SendMessage.$_createMessage)
    ..aOM<InterruptSession>(15, _omitFieldNames ? '' : 'interruptSession',
        subBuilder: InterruptSession.$_createMessage)
    ..aOM<ApprovalDecision>(16, _omitFieldNames ? '' : 'approvalDecision',
        subBuilder: ApprovalDecision.$_createMessage)
    ..aOM<StopSession>(17, _omitFieldNames ? '' : 'stopSession',
        subBuilder: StopSession.$_createMessage)
    ..aOM<ClientPresence>(18, _omitFieldNames ? '' : 'clientPresence',
        subBuilder: ClientPresence.$_createMessage)
    ..aOM<Heartbeat>(19, _omitFieldNames ? '' : 'heartbeat',
        subBuilder: Heartbeat.$_createMessage)
    ..aOM<Welcome>(30, _omitFieldNames ? '' : 'welcome',
        subBuilder: Welcome.$_createMessage)
    ..aOM<Ack>(31, _omitFieldNames ? '' : 'ack',
        subBuilder: Ack.$_createMessage)
    ..aOM<Error>(32, _omitFieldNames ? '' : 'error',
        subBuilder: Error.$_createMessage)
    ..aOM<NodeStatus>(33, _omitFieldNames ? '' : 'nodeStatus',
        subBuilder: NodeStatus.$_createMessage)
    ..aOM<SessionInfo>(34, _omitFieldNames ? '' : 'sessionInfo',
        subBuilder: SessionInfo.$_createMessage)
    ..aOM<TimelineUpdate>(35, _omitFieldNames ? '' : 'timeline',
        subBuilder: TimelineUpdate.$_createMessage)
    ..aOM<ApprovalRequest>(36, _omitFieldNames ? '' : 'approvalRequested',
        subBuilder: ApprovalRequest.$_createMessage)
    ..aOM<ApprovalResolved>(37, _omitFieldNames ? '' : 'approvalResolved',
        subBuilder: ApprovalResolved.$_createMessage)
    ..aOM<SessionRemoved>(38, _omitFieldNames ? '' : 'sessionRemoved',
        subBuilder: SessionRemoved.$_createMessage)
    ..aOM<Preferences>(39, _omitFieldNames ? '' : 'preferences',
        subBuilder: Preferences.$_createMessage)
    ..aOM<Artifact>(40, _omitFieldNames ? '' : 'artifactAdded',
        subBuilder: Artifact.$_createMessage)
    ..aOM<Chat>(41, _omitFieldNames ? '' : 'chat',
        subBuilder: Chat.$_createMessage)
    ..aOM<UpdateManifest>(42, _omitFieldNames ? '' : 'updateAvailable',
        subBuilder: UpdateManifest.$_createMessage)
    ..aOM<NotifyEndpoint>(43, _omitFieldNames ? '' : 'notifyEndpoint',
        subBuilder: NotifyEndpoint.$_createMessage)
    ..aOM<Job>(44, _omitFieldNames ? '' : 'job',
        subBuilder: Job.$_createMessage)
    ..aOM<AgentHello>(50, _omitFieldNames ? '' : 'agentHello',
        subBuilder: AgentHello.$_createMessage)
    ..aOM<SessionIndex>(51, _omitFieldNames ? '' : 'sessionIndex',
        subBuilder: SessionIndex.$_createMessage)
    ..aOM<RawEvents>(52, _omitFieldNames ? '' : 'rawEvents',
        subBuilder: RawEvents.$_createMessage)
    ..aOM<UsageReport>(53, _omitFieldNames ? '' : 'usageReport',
        subBuilder: UsageReport.$_createMessage)
    ..aOM<PlanUsage>(54, _omitFieldNames ? '' : 'planUsage',
        subBuilder: PlanUsage.$_createMessage)
    ..aOM<ScreenSnapshot>(55, _omitFieldNames ? '' : 'screenSnapshot',
        subBuilder: ScreenSnapshot.$_createMessage)
    ..aOM<ModeResult>(56, _omitFieldNames ? '' : 'modeResult',
        subBuilder: ModeResult.$_createMessage)
    ..aOM<CommandResult>(57, _omitFieldNames ? '' : 'commandResult',
        subBuilder: CommandResult.$_createMessage)
    ..aOM<HistoryChunk>(58, _omitFieldNames ? '' : 'historyChunk',
        subBuilder: HistoryChunk.$_createMessage)
    ..aOM<HistorySynced>(59, _omitFieldNames ? '' : 'historySynced',
        subBuilder: HistorySynced.$_createMessage)
    ..aOM<AgentCommand>(60, _omitFieldNames ? '' : 'agentCommand',
        subBuilder: AgentCommand.$_createMessage)
    ..aOM<SyncResult>(61, _omitFieldNames ? '' : 'syncResult',
        subBuilder: SyncResult.$_createMessage)
    ..aOM<JobReport>(62, _omitFieldNames ? '' : 'jobReport',
        subBuilder: JobReport.$_createMessage)
    ..aOM<JobLog>(63, _omitFieldNames ? '' : 'jobLog',
        subBuilder: JobLog.$_createMessage)
    ..aOM<ExecResult>(64, _omitFieldNames ? '' : 'execResult',
        subBuilder: ExecResult.$_createMessage)
    ..aOM<FileResult>(65, _omitFieldNames ? '' : 'fileResult',
        subBuilder: FileResult.$_createMessage)
    ..aOM<JobLogPage>(66, _omitFieldNames ? '' : 'jobLogPage',
        subBuilder: JobLogPage.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Frame clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Frame copyWith(void Function(Frame) updates) =>
      super.copyWith((message) => updates(message as Frame)) as Frame;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Frame() / Frame.new instead')
  static Frame create() => Frame._();
  static $pb.GeneratedMessage $_createMessage() => Frame._();
  @$core.override
  Frame createEmptyInstance() => Frame._();
  @$core.pragma('dart2js:noInline')
  static Frame getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Frame>(Frame.$_createMessage);
  static Frame? _defaultInstance;

  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  @$pb.TagNumber(13)
  @$pb.TagNumber(14)
  @$pb.TagNumber(15)
  @$pb.TagNumber(16)
  @$pb.TagNumber(17)
  @$pb.TagNumber(18)
  @$pb.TagNumber(19)
  @$pb.TagNumber(30)
  @$pb.TagNumber(31)
  @$pb.TagNumber(32)
  @$pb.TagNumber(33)
  @$pb.TagNumber(34)
  @$pb.TagNumber(35)
  @$pb.TagNumber(36)
  @$pb.TagNumber(37)
  @$pb.TagNumber(38)
  @$pb.TagNumber(39)
  @$pb.TagNumber(40)
  @$pb.TagNumber(41)
  @$pb.TagNumber(42)
  @$pb.TagNumber(43)
  @$pb.TagNumber(44)
  @$pb.TagNumber(50)
  @$pb.TagNumber(51)
  @$pb.TagNumber(52)
  @$pb.TagNumber(53)
  @$pb.TagNumber(54)
  @$pb.TagNumber(55)
  @$pb.TagNumber(56)
  @$pb.TagNumber(57)
  @$pb.TagNumber(58)
  @$pb.TagNumber(59)
  @$pb.TagNumber(60)
  @$pb.TagNumber(61)
  @$pb.TagNumber(62)
  @$pb.TagNumber(63)
  @$pb.TagNumber(64)
  @$pb.TagNumber(65)
  @$pb.TagNumber(66)
  Frame_Body whichBody() => _Frame_BodyByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  @$pb.TagNumber(13)
  @$pb.TagNumber(14)
  @$pb.TagNumber(15)
  @$pb.TagNumber(16)
  @$pb.TagNumber(17)
  @$pb.TagNumber(18)
  @$pb.TagNumber(19)
  @$pb.TagNumber(30)
  @$pb.TagNumber(31)
  @$pb.TagNumber(32)
  @$pb.TagNumber(33)
  @$pb.TagNumber(34)
  @$pb.TagNumber(35)
  @$pb.TagNumber(36)
  @$pb.TagNumber(37)
  @$pb.TagNumber(38)
  @$pb.TagNumber(39)
  @$pb.TagNumber(40)
  @$pb.TagNumber(41)
  @$pb.TagNumber(42)
  @$pb.TagNumber(43)
  @$pb.TagNumber(44)
  @$pb.TagNumber(50)
  @$pb.TagNumber(51)
  @$pb.TagNumber(52)
  @$pb.TagNumber(53)
  @$pb.TagNumber(54)
  @$pb.TagNumber(55)
  @$pb.TagNumber(56)
  @$pb.TagNumber(57)
  @$pb.TagNumber(58)
  @$pb.TagNumber(59)
  @$pb.TagNumber(60)
  @$pb.TagNumber(61)
  @$pb.TagNumber(62)
  @$pb.TagNumber(63)
  @$pb.TagNumber(64)
  @$pb.TagNumber(65)
  @$pb.TagNumber(66)
  void clearBody() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $core.int get v => $_getIZ(0);
  @$pb.TagNumber(1)
  set v($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasV() => $_has(0);
  @$pb.TagNumber(1)
  void clearV() => $_clearField(1);

  /// Set by the sender of a command; echoed in reply_to on the Ack or Error.
  @$pb.TagNumber(2)
  $core.String get id => $_getSZ(1);
  @$pb.TagNumber(2)
  set id($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasId() => $_has(1);
  @$pb.TagNumber(2)
  void clearId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get replyTo => $_getSZ(2);
  @$pb.TagNumber(3)
  set replyTo($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasReplyTo() => $_has(2);
  @$pb.TagNumber(3)
  void clearReplyTo() => $_clearField(3);

  /// Per-session sequence number on timeline frames, assigned by the hub.
  @$pb.TagNumber(4)
  $fixnum.Int64 get seq => $_getI64(3);
  @$pb.TagNumber(4)
  set seq($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSeq() => $_has(3);
  @$pb.TagNumber(4)
  void clearSeq() => $_clearField(4);

  /// Client -> hub
  @$pb.TagNumber(10)
  ClientHello get clientHello => $_getN(4);
  @$pb.TagNumber(10)
  set clientHello(ClientHello value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasClientHello() => $_has(4);
  @$pb.TagNumber(10)
  void clearClientHello() => $_clearField(10);
  @$pb.TagNumber(10)
  ClientHello ensureClientHello() => $_ensure(4);

  @$pb.TagNumber(11)
  Subscribe get subscribe => $_getN(5);
  @$pb.TagNumber(11)
  set subscribe(Subscribe value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasSubscribe() => $_has(5);
  @$pb.TagNumber(11)
  void clearSubscribe() => $_clearField(11);
  @$pb.TagNumber(11)
  Subscribe ensureSubscribe() => $_ensure(5);

  @$pb.TagNumber(12)
  Unsubscribe get unsubscribe => $_getN(6);
  @$pb.TagNumber(12)
  set unsubscribe(Unsubscribe value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasUnsubscribe() => $_has(6);
  @$pb.TagNumber(12)
  void clearUnsubscribe() => $_clearField(12);
  @$pb.TagNumber(12)
  Unsubscribe ensureUnsubscribe() => $_ensure(6);

  @$pb.TagNumber(13)
  CreateSession get createSession => $_getN(7);
  @$pb.TagNumber(13)
  set createSession(CreateSession value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasCreateSession() => $_has(7);
  @$pb.TagNumber(13)
  void clearCreateSession() => $_clearField(13);
  @$pb.TagNumber(13)
  CreateSession ensureCreateSession() => $_ensure(7);

  @$pb.TagNumber(14)
  SendMessage get sendMessage => $_getN(8);
  @$pb.TagNumber(14)
  set sendMessage(SendMessage value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasSendMessage() => $_has(8);
  @$pb.TagNumber(14)
  void clearSendMessage() => $_clearField(14);
  @$pb.TagNumber(14)
  SendMessage ensureSendMessage() => $_ensure(8);

  @$pb.TagNumber(15)
  InterruptSession get interruptSession => $_getN(9);
  @$pb.TagNumber(15)
  set interruptSession(InterruptSession value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasInterruptSession() => $_has(9);
  @$pb.TagNumber(15)
  void clearInterruptSession() => $_clearField(15);
  @$pb.TagNumber(15)
  InterruptSession ensureInterruptSession() => $_ensure(9);

  @$pb.TagNumber(16)
  ApprovalDecision get approvalDecision => $_getN(10);
  @$pb.TagNumber(16)
  set approvalDecision(ApprovalDecision value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasApprovalDecision() => $_has(10);
  @$pb.TagNumber(16)
  void clearApprovalDecision() => $_clearField(16);
  @$pb.TagNumber(16)
  ApprovalDecision ensureApprovalDecision() => $_ensure(10);

  @$pb.TagNumber(17)
  StopSession get stopSession => $_getN(11);
  @$pb.TagNumber(17)
  set stopSession(StopSession value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasStopSession() => $_has(11);
  @$pb.TagNumber(17)
  void clearStopSession() => $_clearField(17);
  @$pb.TagNumber(17)
  StopSession ensureStopSession() => $_ensure(11);

  /// The app is in the foreground (or not); backups run while one is.
  @$pb.TagNumber(18)
  ClientPresence get clientPresence => $_getN(12);
  @$pb.TagNumber(18)
  set clientPresence(ClientPresence value) => $_setField(18, value);
  @$pb.TagNumber(18)
  $core.bool hasClientPresence() => $_has(12);
  @$pb.TagNumber(18)
  void clearClientPresence() => $_clearField(18);
  @$pb.TagNumber(18)
  ClientPresence ensureClientPresence() => $_ensure(12);

  /// Is the connection alive? The hub answers with an Ack (hubs before 0.17
  /// answer with an unsupported Error, which says the same).
  @$pb.TagNumber(19)
  Heartbeat get heartbeat => $_getN(13);
  @$pb.TagNumber(19)
  set heartbeat(Heartbeat value) => $_setField(19, value);
  @$pb.TagNumber(19)
  $core.bool hasHeartbeat() => $_has(13);
  @$pb.TagNumber(19)
  void clearHeartbeat() => $_clearField(19);
  @$pb.TagNumber(19)
  Heartbeat ensureHeartbeat() => $_ensure(13);

  /// Hub -> client
  @$pb.TagNumber(30)
  Welcome get welcome => $_getN(14);
  @$pb.TagNumber(30)
  set welcome(Welcome value) => $_setField(30, value);
  @$pb.TagNumber(30)
  $core.bool hasWelcome() => $_has(14);
  @$pb.TagNumber(30)
  void clearWelcome() => $_clearField(30);
  @$pb.TagNumber(30)
  Welcome ensureWelcome() => $_ensure(14);

  @$pb.TagNumber(31)
  Ack get ack => $_getN(15);
  @$pb.TagNumber(31)
  set ack(Ack value) => $_setField(31, value);
  @$pb.TagNumber(31)
  $core.bool hasAck() => $_has(15);
  @$pb.TagNumber(31)
  void clearAck() => $_clearField(31);
  @$pb.TagNumber(31)
  Ack ensureAck() => $_ensure(15);

  @$pb.TagNumber(32)
  Error get error => $_getN(16);
  @$pb.TagNumber(32)
  set error(Error value) => $_setField(32, value);
  @$pb.TagNumber(32)
  $core.bool hasError() => $_has(16);
  @$pb.TagNumber(32)
  void clearError() => $_clearField(32);
  @$pb.TagNumber(32)
  Error ensureError() => $_ensure(16);

  @$pb.TagNumber(33)
  NodeStatus get nodeStatus => $_getN(17);
  @$pb.TagNumber(33)
  set nodeStatus(NodeStatus value) => $_setField(33, value);
  @$pb.TagNumber(33)
  $core.bool hasNodeStatus() => $_has(17);
  @$pb.TagNumber(33)
  void clearNodeStatus() => $_clearField(33);
  @$pb.TagNumber(33)
  NodeStatus ensureNodeStatus() => $_ensure(17);

  @$pb.TagNumber(34)
  SessionInfo get sessionInfo => $_getN(18);
  @$pb.TagNumber(34)
  set sessionInfo(SessionInfo value) => $_setField(34, value);
  @$pb.TagNumber(34)
  $core.bool hasSessionInfo() => $_has(18);
  @$pb.TagNumber(34)
  void clearSessionInfo() => $_clearField(34);
  @$pb.TagNumber(34)
  SessionInfo ensureSessionInfo() => $_ensure(18);

  @$pb.TagNumber(35)
  TimelineUpdate get timeline => $_getN(19);
  @$pb.TagNumber(35)
  set timeline(TimelineUpdate value) => $_setField(35, value);
  @$pb.TagNumber(35)
  $core.bool hasTimeline() => $_has(19);
  @$pb.TagNumber(35)
  void clearTimeline() => $_clearField(35);
  @$pb.TagNumber(35)
  TimelineUpdate ensureTimeline() => $_ensure(19);

  @$pb.TagNumber(36)
  ApprovalRequest get approvalRequested => $_getN(20);
  @$pb.TagNumber(36)
  set approvalRequested(ApprovalRequest value) => $_setField(36, value);
  @$pb.TagNumber(36)
  $core.bool hasApprovalRequested() => $_has(20);
  @$pb.TagNumber(36)
  void clearApprovalRequested() => $_clearField(36);
  @$pb.TagNumber(36)
  ApprovalRequest ensureApprovalRequested() => $_ensure(20);

  @$pb.TagNumber(37)
  ApprovalResolved get approvalResolved => $_getN(21);
  @$pb.TagNumber(37)
  set approvalResolved(ApprovalResolved value) => $_setField(37, value);
  @$pb.TagNumber(37)
  $core.bool hasApprovalResolved() => $_has(21);
  @$pb.TagNumber(37)
  void clearApprovalResolved() => $_clearField(37);
  @$pb.TagNumber(37)
  ApprovalResolved ensureApprovalResolved() => $_ensure(21);

  @$pb.TagNumber(38)
  SessionRemoved get sessionRemoved => $_getN(22);
  @$pb.TagNumber(38)
  set sessionRemoved(SessionRemoved value) => $_setField(38, value);
  @$pb.TagNumber(38)
  $core.bool hasSessionRemoved() => $_has(22);
  @$pb.TagNumber(38)
  void clearSessionRemoved() => $_clearField(38);
  @$pb.TagNumber(38)
  SessionRemoved ensureSessionRemoved() => $_ensure(22);

  /// The shared app settings changed (sent to every client).
  @$pb.TagNumber(39)
  Preferences get preferences => $_getN(23);
  @$pb.TagNumber(39)
  set preferences(Preferences value) => $_setField(39, value);
  @$pb.TagNumber(39)
  $core.bool hasPreferences() => $_has(23);
  @$pb.TagNumber(39)
  void clearPreferences() => $_clearField(39);
  @$pb.TagNumber(39)
  Preferences ensurePreferences() => $_ensure(23);

  /// A file was added to the artifact store (sent to every client).
  @$pb.TagNumber(40)
  Artifact get artifactAdded => $_getN(24);
  @$pb.TagNumber(40)
  set artifactAdded(Artifact value) => $_setField(40, value);
  @$pb.TagNumber(40)
  $core.bool hasArtifactAdded() => $_has(24);
  @$pb.TagNumber(40)
  void clearArtifactAdded() => $_clearField(40);
  @$pb.TagNumber(40)
  Artifact ensureArtifactAdded() => $_ensure(24);

  /// A chat was created or changed (sent to every client).
  @$pb.TagNumber(41)
  Chat get chat => $_getN(25);
  @$pb.TagNumber(41)
  set chat(Chat value) => $_setField(41, value);
  @$pb.TagNumber(41)
  $core.bool hasChat() => $_has(25);
  @$pb.TagNumber(41)
  void clearChat() => $_clearField(41);
  @$pb.TagNumber(41)
  Chat ensureChat() => $_ensure(25);

  /// A newer release is available (sent to every client).
  @$pb.TagNumber(42)
  UpdateManifest get updateAvailable => $_getN(26);
  @$pb.TagNumber(42)
  set updateAvailable(UpdateManifest value) => $_setField(42, value);
  @$pb.TagNumber(42)
  $core.bool hasUpdateAvailable() => $_has(26);
  @$pb.TagNumber(42)
  void clearUpdateAvailable() => $_clearField(42);
  @$pb.TagNumber(42)
  UpdateManifest ensureUpdateAvailable() => $_ensure(26);

  /// Where notifications can be fetched from outside the tailnet changed.
  @$pb.TagNumber(43)
  NotifyEndpoint get notifyEndpoint => $_getN(27);
  @$pb.TagNumber(43)
  set notifyEndpoint(NotifyEndpoint value) => $_setField(43, value);
  @$pb.TagNumber(43)
  $core.bool hasNotifyEndpoint() => $_has(27);
  @$pb.TagNumber(43)
  void clearNotifyEndpoint() => $_clearField(43);
  @$pb.TagNumber(43)
  NotifyEndpoint ensureNotifyEndpoint() => $_ensure(27);

  /// A job was started or changed state (sent to every client).
  @$pb.TagNumber(44)
  Job get job => $_getN(28);
  @$pb.TagNumber(44)
  set job(Job value) => $_setField(44, value);
  @$pb.TagNumber(44)
  $core.bool hasJob() => $_has(28);
  @$pb.TagNumber(44)
  void clearJob() => $_clearField(44);
  @$pb.TagNumber(44)
  Job ensureJob() => $_ensure(28);

  /// Agent -> hub
  @$pb.TagNumber(50)
  AgentHello get agentHello => $_getN(29);
  @$pb.TagNumber(50)
  set agentHello(AgentHello value) => $_setField(50, value);
  @$pb.TagNumber(50)
  $core.bool hasAgentHello() => $_has(29);
  @$pb.TagNumber(50)
  void clearAgentHello() => $_clearField(50);
  @$pb.TagNumber(50)
  AgentHello ensureAgentHello() => $_ensure(29);

  @$pb.TagNumber(51)
  SessionIndex get sessionIndex => $_getN(30);
  @$pb.TagNumber(51)
  set sessionIndex(SessionIndex value) => $_setField(51, value);
  @$pb.TagNumber(51)
  $core.bool hasSessionIndex() => $_has(30);
  @$pb.TagNumber(51)
  void clearSessionIndex() => $_clearField(51);
  @$pb.TagNumber(51)
  SessionIndex ensureSessionIndex() => $_ensure(30);

  @$pb.TagNumber(52)
  RawEvents get rawEvents => $_getN(31);
  @$pb.TagNumber(52)
  set rawEvents(RawEvents value) => $_setField(52, value);
  @$pb.TagNumber(52)
  $core.bool hasRawEvents() => $_has(31);
  @$pb.TagNumber(52)
  void clearRawEvents() => $_clearField(52);
  @$pb.TagNumber(52)
  RawEvents ensureRawEvents() => $_ensure(31);

  /// Token usage read from transcripts, per assistant message.
  @$pb.TagNumber(53)
  UsageReport get usageReport => $_getN(32);
  @$pb.TagNumber(53)
  set usageReport(UsageReport value) => $_setField(53, value);
  @$pb.TagNumber(53)
  $core.bool hasUsageReport() => $_has(32);
  @$pb.TagNumber(53)
  void clearUsageReport() => $_clearField(53);
  @$pb.TagNumber(53)
  UsageReport ensureUsageReport() => $_ensure(32);

  /// The node's plan limits, from `claude -p /usage`.
  @$pb.TagNumber(54)
  PlanUsage get planUsage => $_getN(33);
  @$pb.TagNumber(54)
  set planUsage(PlanUsage value) => $_setField(54, value);
  @$pb.TagNumber(54)
  $core.bool hasPlanUsage() => $_has(33);
  @$pb.TagNumber(54)
  void clearPlanUsage() => $_clearField(54);
  @$pb.TagNumber(54)
  PlanUsage ensurePlanUsage() => $_ensure(33);

  /// A session's terminal screen (agent -> hub, and hub -> subscribers).
  @$pb.TagNumber(55)
  ScreenSnapshot get screenSnapshot => $_getN(34);
  @$pb.TagNumber(55)
  set screenSnapshot(ScreenSnapshot value) => $_setField(55, value);
  @$pb.TagNumber(55)
  $core.bool hasScreenSnapshot() => $_has(34);
  @$pb.TagNumber(55)
  void clearScreenSnapshot() => $_clearField(55);
  @$pb.TagNumber(55)
  ScreenSnapshot ensureScreenSnapshot() => $_ensure(34);

  /// How a SetMode went.
  @$pb.TagNumber(56)
  ModeResult get modeResult => $_getN(35);
  @$pb.TagNumber(56)
  set modeResult(ModeResult value) => $_setField(56, value);
  @$pb.TagNumber(56)
  $core.bool hasModeResult() => $_has(35);
  @$pb.TagNumber(56)
  void clearModeResult() => $_clearField(56);
  @$pb.TagNumber(56)
  ModeResult ensureModeResult() => $_ensure(35);

  /// A command the node couldn't carry out, e.g. an interrupt that didn't
  /// land; the hub shows it on the session.
  @$pb.TagNumber(57)
  CommandResult get commandResult => $_getN(36);
  @$pb.TagNumber(57)
  set commandResult(CommandResult value) => $_setField(57, value);
  @$pb.TagNumber(57)
  $core.bool hasCommandResult() => $_has(36);
  @$pb.TagNumber(57)
  void clearCommandResult() => $_clearField(57);
  @$pb.TagNumber(57)
  CommandResult ensureCommandResult() => $_ensure(36);

  /// Transcript bytes for the hub's history (agent -> hub), and the end of
  /// a sync run.
  @$pb.TagNumber(58)
  HistoryChunk get historyChunk => $_getN(37);
  @$pb.TagNumber(58)
  set historyChunk(HistoryChunk value) => $_setField(58, value);
  @$pb.TagNumber(58)
  $core.bool hasHistoryChunk() => $_has(37);
  @$pb.TagNumber(58)
  void clearHistoryChunk() => $_clearField(58);
  @$pb.TagNumber(58)
  HistoryChunk ensureHistoryChunk() => $_ensure(37);

  @$pb.TagNumber(59)
  HistorySynced get historySynced => $_getN(38);
  @$pb.TagNumber(59)
  set historySynced(HistorySynced value) => $_setField(59, value);
  @$pb.TagNumber(59)
  $core.bool hasHistorySynced() => $_has(38);
  @$pb.TagNumber(59)
  void clearHistorySynced() => $_clearField(59);
  @$pb.TagNumber(59)
  HistorySynced ensureHistorySynced() => $_ensure(38);

  /// Hub -> agent
  @$pb.TagNumber(60)
  AgentCommand get agentCommand => $_getN(39);
  @$pb.TagNumber(60)
  set agentCommand(AgentCommand value) => $_setField(60, value);
  @$pb.TagNumber(60)
  $core.bool hasAgentCommand() => $_has(39);
  @$pb.TagNumber(60)
  void clearAgentCommand() => $_clearField(60);
  @$pb.TagNumber(60)
  AgentCommand ensureAgentCommand() => $_ensure(39);

  /// How a SyncProject went (agent -> hub).
  @$pb.TagNumber(61)
  SyncResult get syncResult => $_getN(40);
  @$pb.TagNumber(61)
  set syncResult(SyncResult value) => $_setField(61, value);
  @$pb.TagNumber(61)
  $core.bool hasSyncResult() => $_has(40);
  @$pb.TagNumber(61)
  void clearSyncResult() => $_clearField(61);
  @$pb.TagNumber(61)
  SyncResult ensureSyncResult() => $_ensure(40);

  /// The node's jobs: all of them on connect (full), then each change.
  @$pb.TagNumber(62)
  JobReport get jobReport => $_getN(41);
  @$pb.TagNumber(62)
  set jobReport(JobReport value) => $_setField(62, value);
  @$pb.TagNumber(62)
  $core.bool hasJobReport() => $_has(41);
  @$pb.TagNumber(62)
  void clearJobReport() => $_clearField(62);
  @$pb.TagNumber(62)
  JobReport ensureJobReport() => $_ensure(41);

  /// New lines of a job's output.
  @$pb.TagNumber(63)
  JobLog get jobLog => $_getN(42);
  @$pb.TagNumber(63)
  set jobLog(JobLog value) => $_setField(63, value);
  @$pb.TagNumber(63)
  $core.bool hasJobLog() => $_has(42);
  @$pb.TagNumber(63)
  void clearJobLog() => $_clearField(63);
  @$pb.TagNumber(63)
  JobLog ensureJobLog() => $_ensure(42);

  /// How an Exec went (agent -> hub).
  @$pb.TagNumber(64)
  ExecResult get execResult => $_getN(43);
  @$pb.TagNumber(64)
  set execResult(ExecResult value) => $_setField(64, value);
  @$pb.TagNumber(64)
  $core.bool hasExecResult() => $_has(43);
  @$pb.TagNumber(64)
  void clearExecResult() => $_clearField(64);
  @$pb.TagNumber(64)
  ExecResult ensureExecResult() => $_ensure(43);

  /// How a FileOp went (agent -> hub).
  @$pb.TagNumber(65)
  FileResult get fileResult => $_getN(44);
  @$pb.TagNumber(65)
  set fileResult(FileResult value) => $_setField(65, value);
  @$pb.TagNumber(65)
  $core.bool hasFileResult() => $_has(44);
  @$pb.TagNumber(65)
  void clearFileResult() => $_clearField(65);
  @$pb.TagNumber(65)
  FileResult ensureFileResult() => $_ensure(44);

  /// A page of a job's log file (agent -> hub).
  @$pb.TagNumber(66)
  JobLogPage get jobLogPage => $_getN(45);
  @$pb.TagNumber(66)
  set jobLogPage(JobLogPage value) => $_setField(66, value);
  @$pb.TagNumber(66)
  $core.bool hasJobLogPage() => $_has(45);
  @$pb.TagNumber(66)
  void clearJobLogPage() => $_clearField(66);
  @$pb.TagNumber(66)
  JobLogPage ensureJobLogPage() => $_ensure(45);
}

class NodeStatus extends $pb.GeneratedMessage {
  factory NodeStatus({
    $core.String? node,
    $core.bool? online,
    $core.String? os,
    $core.String? hostname,
    $core.String? claudeVersion,
    $core.String? agentVersion,
    $fixnum.Int64? lastSeenMs,
    $core.int? runningSessions,
    $core.String? ip,
    $fixnum.Int64? historySyncedMs,
    $core.Iterable<$core.String>? capabilities,
    $core.Iterable<DoctorCheck>? checks,
    $core.Iterable<Gpu>? gpus,
    $fixnum.Int64? memoryBytes,
    $core.int? cpus,
    NodeState? state,
    $core.String? tailnetName,
    $core.String? owner,
    $core.Iterable<DeviceGrant>? grants,
    $core.Iterable<DeviceSlot>? slots,
  }) {
    final result = NodeStatus._();
    if (node != null) result.node = node;
    if (online != null) result.online = online;
    if (os != null) result.os = os;
    if (hostname != null) result.hostname = hostname;
    if (claudeVersion != null) result.claudeVersion = claudeVersion;
    if (agentVersion != null) result.agentVersion = agentVersion;
    if (lastSeenMs != null) result.lastSeenMs = lastSeenMs;
    if (runningSessions != null) result.runningSessions = runningSessions;
    if (ip != null) result.ip = ip;
    if (historySyncedMs != null) result.historySyncedMs = historySyncedMs;
    if (capabilities != null) result.capabilities.addAll(capabilities);
    if (checks != null) result.checks.addAll(checks);
    if (gpus != null) result.gpus.addAll(gpus);
    if (memoryBytes != null) result.memoryBytes = memoryBytes;
    if (cpus != null) result.cpus = cpus;
    if (state != null) result.state = state;
    if (tailnetName != null) result.tailnetName = tailnetName;
    if (owner != null) result.owner = owner;
    if (grants != null) result.grants.addAll(grants);
    if (slots != null) result.slots.addAll(slots);
    return result;
  }

  NodeStatus._();

  factory NodeStatus.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NodeStatus()..mergeFromBuffer(data, registry);
  factory NodeStatus.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NodeStatus()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NodeStatus',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: NodeStatus.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'node')
    ..aOB(2, _omitFieldNames ? '' : 'online')
    ..aOS(3, _omitFieldNames ? '' : 'os')
    ..aOS(4, _omitFieldNames ? '' : 'hostname')
    ..aOS(5, _omitFieldNames ? '' : 'claudeVersion')
    ..aOS(6, _omitFieldNames ? '' : 'agentVersion')
    ..aInt64(7, _omitFieldNames ? '' : 'lastSeenMs')
    ..aI(8, _omitFieldNames ? '' : 'runningSessions')
    ..aOS(9, _omitFieldNames ? '' : 'ip')
    ..aInt64(10, _omitFieldNames ? '' : 'historySyncedMs')
    ..pPS(11, _omitFieldNames ? '' : 'capabilities')
    ..pPM<DoctorCheck>(12, _omitFieldNames ? '' : 'checks',
        subBuilder: DoctorCheck.$_createMessage)
    ..pPM<Gpu>(13, _omitFieldNames ? '' : 'gpus',
        subBuilder: Gpu.$_createMessage)
    ..aInt64(14, _omitFieldNames ? '' : 'memoryBytes')
    ..aI(15, _omitFieldNames ? '' : 'cpus')
    ..aE<NodeState>(16, _omitFieldNames ? '' : 'state',
        enumValues: NodeState.values)
    ..aOS(17, _omitFieldNames ? '' : 'tailnetName')
    ..aOS(20, _omitFieldNames ? '' : 'owner')
    ..pPM<DeviceGrant>(21, _omitFieldNames ? '' : 'grants',
        subBuilder: DeviceGrant.$_createMessage)
    ..pPM<DeviceSlot>(22, _omitFieldNames ? '' : 'slots',
        subBuilder: DeviceSlot.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NodeStatus clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NodeStatus copyWith(void Function(NodeStatus) updates) =>
      super.copyWith((message) => updates(message as NodeStatus)) as NodeStatus;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use NodeStatus() / NodeStatus.new instead')
  static NodeStatus create() => NodeStatus._();
  static $pb.GeneratedMessage $_createMessage() => NodeStatus._();
  @$core.override
  NodeStatus createEmptyInstance() => NodeStatus._();
  @$core.pragma('dart2js:noInline')
  static NodeStatus getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NodeStatus>(NodeStatus.$_createMessage);
  static NodeStatus? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get node => $_getSZ(0);
  @$pb.TagNumber(1)
  set node($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNode() => $_has(0);
  @$pb.TagNumber(1)
  void clearNode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get online => $_getBF(1);
  @$pb.TagNumber(2)
  set online($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOnline() => $_has(1);
  @$pb.TagNumber(2)
  void clearOnline() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get os => $_getSZ(2);
  @$pb.TagNumber(3)
  set os($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOs() => $_has(2);
  @$pb.TagNumber(3)
  void clearOs() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get hostname => $_getSZ(3);
  @$pb.TagNumber(4)
  set hostname($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasHostname() => $_has(3);
  @$pb.TagNumber(4)
  void clearHostname() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get claudeVersion => $_getSZ(4);
  @$pb.TagNumber(5)
  set claudeVersion($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasClaudeVersion() => $_has(4);
  @$pb.TagNumber(5)
  void clearClaudeVersion() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get agentVersion => $_getSZ(5);
  @$pb.TagNumber(6)
  set agentVersion($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasAgentVersion() => $_has(5);
  @$pb.TagNumber(6)
  void clearAgentVersion() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get lastSeenMs => $_getI64(6);
  @$pb.TagNumber(7)
  set lastSeenMs($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasLastSeenMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearLastSeenMs() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get runningSessions => $_getIZ(7);
  @$pb.TagNumber(8)
  set runningSessions($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasRunningSessions() => $_has(7);
  @$pb.TagNumber(8)
  void clearRunningSessions() => $_clearField(8);

  /// The address the agent connects to the hub from, set by the hub.
  @$pb.TagNumber(9)
  $core.String get ip => $_getSZ(8);
  @$pb.TagNumber(9)
  set ip($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasIp() => $_has(8);
  @$pb.TagNumber(9)
  void clearIp() => $_clearField(9);

  /// When the node's transcripts were last fully synced to the hub's history.
  @$pb.TagNumber(10)
  $fixnum.Int64 get historySyncedMs => $_getI64(9);
  @$pb.TagNumber(10)
  set historySyncedMs($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasHistorySyncedMs() => $_has(9);
  @$pb.TagNumber(10)
  void clearHistorySyncedMs() => $_clearField(10);

  /// What this machine can build or run, found by the agent: tool names
  /// such as "flutter", "gradle", "android-sdk", "go", "docker", "tmux".
  @$pb.TagNumber(11)
  $pb.PbList<$core.String> get capabilities => $_getList(10);

  /// What the agent checked about this machine, for the device's checklist.
  @$pb.TagNumber(12)
  $pb.PbList<DoctorCheck> get checks => $_getList(11);

  /// The machine's hardware, for placing work: GPUs, memory and CPU count.
  @$pb.TagNumber(13)
  $pb.PbList<Gpu> get gpus => $_getList(12);

  @$pb.TagNumber(14)
  $fixnum.Int64 get memoryBytes => $_getI64(13);
  @$pb.TagNumber(14)
  set memoryBytes($fixnum.Int64 value) => $_setInt64(13, value);
  @$pb.TagNumber(14)
  $core.bool hasMemoryBytes() => $_has(13);
  @$pb.TagNumber(14)
  void clearMemoryBytes() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.int get cpus => $_getIZ(14);
  @$pb.TagNumber(15)
  set cpus($core.int value) => $_setSignedInt32(14, value);
  @$pb.TagNumber(15)
  $core.bool hasCpus() => $_has(14);
  @$pb.TagNumber(15)
  void clearCpus() => $_clearField(15);

  /// Set by the hub from the agent's connection and heartbeats; online is
  /// true unless this is offline.
  @$pb.TagNumber(16)
  NodeState get state => $_getN(15);
  @$pb.TagNumber(16)
  set state(NodeState value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasState() => $_has(15);
  @$pb.TagNumber(16)
  void clearState() => $_clearField(16);

  /// The machine's MagicDNS name, from the hub's background tailscale read.
  @$pb.TagNumber(17)
  $core.String get tailnetName => $_getSZ(16);
  @$pb.TagNumber(17)
  set tailnetName($core.String value) => $_setString(16, value);
  @$pb.TagNumber(17)
  $core.bool hasTailnetName() => $_has(16);
  @$pb.TagNumber(17)
  void clearTailnetName() => $_clearField(17);

  /// The user whose device this is, and who else may use it; set by the
  /// hub. grants is sent to the owner only.
  @$pb.TagNumber(20)
  $core.String get owner => $_getSZ(17);
  @$pb.TagNumber(20)
  set owner($core.String value) => $_setString(17, value);
  @$pb.TagNumber(20)
  $core.bool hasOwner() => $_has(17);
  @$pb.TagNumber(20)
  void clearOwner() => $_clearField(20);

  @$pb.TagNumber(21)
  $pb.PbList<DeviceGrant> get grants => $_getList(18);

  @$pb.TagNumber(22)
  $pb.PbList<DeviceSlot> get slots => $_getList(19);
}

class Gpu extends $pb.GeneratedMessage {
  factory Gpu({
    $core.String? name,
    $fixnum.Int64? memoryBytes,
  }) {
    final result = Gpu._();
    if (name != null) result.name = name;
    if (memoryBytes != null) result.memoryBytes = memoryBytes;
    return result;
  }

  Gpu._();

  factory Gpu.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Gpu()..mergeFromBuffer(data, registry);
  factory Gpu.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Gpu()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Gpu',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: Gpu.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aInt64(2, _omitFieldNames ? '' : 'memoryBytes')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Gpu clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Gpu copyWith(void Function(Gpu) updates) =>
      super.copyWith((message) => updates(message as Gpu)) as Gpu;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Gpu() / Gpu.new instead')
  static Gpu create() => Gpu._();
  static $pb.GeneratedMessage $_createMessage() => Gpu._();
  @$core.override
  Gpu createEmptyInstance() => Gpu._();
  @$core.pragma('dart2js:noInline')
  static Gpu getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Gpu>(Gpu.$_createMessage);
  static Gpu? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  /// 0 when the agent could not tell.
  @$pb.TagNumber(2)
  $fixnum.Int64 get memoryBytes => $_getI64(1);
  @$pb.TagNumber(2)
  set memoryBytes($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMemoryBytes() => $_has(1);
  @$pb.TagNumber(2)
  void clearMemoryBytes() => $_clearField(2);
}

/// One thing the agent checked: is Claude Code here, are its hooks in, and so on.
class DoctorCheck extends $pb.GeneratedMessage {
  factory DoctorCheck({
    $core.String? id,
    $core.String? label,
    $core.bool? ok,
    $core.String? detail,
    $core.bool? required,
  }) {
    final result = DoctorCheck._();
    if (id != null) result.id = id;
    if (label != null) result.label = label;
    if (ok != null) result.ok = ok;
    if (detail != null) result.detail = detail;
    if (required != null) result.required = required;
    return result;
  }

  DoctorCheck._();

  factory DoctorCheck.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DoctorCheck()..mergeFromBuffer(data, registry);
  factory DoctorCheck.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DoctorCheck()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DoctorCheck',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: DoctorCheck.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'label')
    ..aOB(3, _omitFieldNames ? '' : 'ok')
    ..aOS(4, _omitFieldNames ? '' : 'detail')
    ..aOB(5, _omitFieldNames ? '' : 'required')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DoctorCheck clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DoctorCheck copyWith(void Function(DoctorCheck) updates) =>
      super.copyWith((message) => updates(message as DoctorCheck))
          as DoctorCheck;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DoctorCheck() / DoctorCheck.new instead')
  static DoctorCheck create() => DoctorCheck._();
  static $pb.GeneratedMessage $_createMessage() => DoctorCheck._();
  @$core.override
  DoctorCheck createEmptyInstance() => DoctorCheck._();
  @$core.pragma('dart2js:noInline')
  static DoctorCheck getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DoctorCheck>(
          DoctorCheck.$_createMessage);
  static DoctorCheck? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get label => $_getSZ(1);
  @$pb.TagNumber(2)
  set label($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLabel() => $_has(1);
  @$pb.TagNumber(2)
  void clearLabel() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get ok => $_getBF(2);
  @$pb.TagNumber(3)
  set ok($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOk() => $_has(2);
  @$pb.TagNumber(3)
  void clearOk() => $_clearField(3);

  /// What was found, or what to do about it.
  @$pb.TagNumber(4)
  $core.String get detail => $_getSZ(3);
  @$pb.TagNumber(4)
  set detail($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDetail() => $_has(3);
  @$pb.TagNumber(4)
  void clearDetail() => $_clearField(4);

  /// Without it Tether cannot work on this machine (as opposed to a nicety).
  @$pb.TagNumber(5)
  $core.bool get required => $_getBF(4);
  @$pb.TagNumber(5)
  set required($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRequired() => $_has(4);
  @$pb.TagNumber(5)
  void clearRequired() => $_clearField(5);
}

class SessionInfo extends $pb.GeneratedMessage {
  factory SessionInfo({
    $core.String? id,
    $core.String? node,
    $core.String? title,
    $core.String? cwd,
    $core.String? gitBranch,
    $fixnum.Int64? createdMs,
    $fixnum.Int64? updatedMs,
    $core.int? messageCount,
    SessionState? state,
    $core.String? lastPrompt,
    $core.String? claudeVersion,
    $core.String? model,
    $core.Iterable<$0.Todo>? todos,
    $core.double? lastCostUsd,
    $core.String? error,
    SessionHost? host,
    $core.String? attachCommand,
    $core.bool? terminalInput,
    $core.bool? archived,
    $core.String? parent,
    $core.String? forkPoint,
    $core.String? lineage,
    $core.bool? scratch,
    $core.bool? global,
    $core.String? codebase,
    $core.String? snapshot,
    $core.String? permissionMode,
    $fixnum.Int64? modeRevertMs,
    $core.String? modeRevertTo,
    $fixnum.Int64? backedUpMs,
    $fixnum.Int64? backedUpBytes,
    $core.String? owner,
    $core.String? profile,
    $core.String? taskRole,
    $core.String? parentTask,
  }) {
    final result = SessionInfo._();
    if (id != null) result.id = id;
    if (node != null) result.node = node;
    if (title != null) result.title = title;
    if (cwd != null) result.cwd = cwd;
    if (gitBranch != null) result.gitBranch = gitBranch;
    if (createdMs != null) result.createdMs = createdMs;
    if (updatedMs != null) result.updatedMs = updatedMs;
    if (messageCount != null) result.messageCount = messageCount;
    if (state != null) result.state = state;
    if (lastPrompt != null) result.lastPrompt = lastPrompt;
    if (claudeVersion != null) result.claudeVersion = claudeVersion;
    if (model != null) result.model = model;
    if (todos != null) result.todos.addAll(todos);
    if (lastCostUsd != null) result.lastCostUsd = lastCostUsd;
    if (error != null) result.error = error;
    if (host != null) result.host = host;
    if (attachCommand != null) result.attachCommand = attachCommand;
    if (terminalInput != null) result.terminalInput = terminalInput;
    if (archived != null) result.archived = archived;
    if (parent != null) result.parent = parent;
    if (forkPoint != null) result.forkPoint = forkPoint;
    if (lineage != null) result.lineage = lineage;
    if (scratch != null) result.scratch = scratch;
    if (global != null) result.global = global;
    if (codebase != null) result.codebase = codebase;
    if (snapshot != null) result.snapshot = snapshot;
    if (permissionMode != null) result.permissionMode = permissionMode;
    if (modeRevertMs != null) result.modeRevertMs = modeRevertMs;
    if (modeRevertTo != null) result.modeRevertTo = modeRevertTo;
    if (backedUpMs != null) result.backedUpMs = backedUpMs;
    if (backedUpBytes != null) result.backedUpBytes = backedUpBytes;
    if (owner != null) result.owner = owner;
    if (profile != null) result.profile = profile;
    if (taskRole != null) result.taskRole = taskRole;
    if (parentTask != null) result.parentTask = parentTask;
    return result;
  }

  SessionInfo._();

  factory SessionInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionInfo()..mergeFromBuffer(data, registry);
  factory SessionInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: SessionInfo.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'node')
    ..aOS(3, _omitFieldNames ? '' : 'title')
    ..aOS(4, _omitFieldNames ? '' : 'cwd')
    ..aOS(5, _omitFieldNames ? '' : 'gitBranch')
    ..aInt64(6, _omitFieldNames ? '' : 'createdMs')
    ..aInt64(7, _omitFieldNames ? '' : 'updatedMs')
    ..aI(8, _omitFieldNames ? '' : 'messageCount')
    ..aE<SessionState>(9, _omitFieldNames ? '' : 'state',
        enumValues: SessionState.values)
    ..aOS(10, _omitFieldNames ? '' : 'lastPrompt')
    ..aOS(11, _omitFieldNames ? '' : 'claudeVersion')
    ..aOS(12, _omitFieldNames ? '' : 'model')
    ..pPM<$0.Todo>(13, _omitFieldNames ? '' : 'todos',
        subBuilder: $0.Todo.$_createMessage)
    ..aD(14, _omitFieldNames ? '' : 'lastCostUsd')
    ..aOS(15, _omitFieldNames ? '' : 'error')
    ..aE<SessionHost>(16, _omitFieldNames ? '' : 'host',
        enumValues: SessionHost.values)
    ..aOS(17, _omitFieldNames ? '' : 'attachCommand')
    ..aOB(18, _omitFieldNames ? '' : 'terminalInput')
    ..aOB(19, _omitFieldNames ? '' : 'archived')
    ..aOS(20, _omitFieldNames ? '' : 'parent')
    ..aOS(21, _omitFieldNames ? '' : 'forkPoint')
    ..aOS(22, _omitFieldNames ? '' : 'lineage')
    ..aOB(23, _omitFieldNames ? '' : 'scratch')
    ..aOB(24, _omitFieldNames ? '' : 'global')
    ..aOS(25, _omitFieldNames ? '' : 'codebase')
    ..aOS(26, _omitFieldNames ? '' : 'snapshot')
    ..aOS(27, _omitFieldNames ? '' : 'permissionMode')
    ..aInt64(28, _omitFieldNames ? '' : 'modeRevertMs')
    ..aOS(29, _omitFieldNames ? '' : 'modeRevertTo')
    ..aInt64(30, _omitFieldNames ? '' : 'backedUpMs')
    ..aInt64(31, _omitFieldNames ? '' : 'backedUpBytes')
    ..aOS(32, _omitFieldNames ? '' : 'owner')
    ..aOS(33, _omitFieldNames ? '' : 'profile')
    ..aOS(34, _omitFieldNames ? '' : 'taskRole')
    ..aOS(35, _omitFieldNames ? '' : 'parentTask')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionInfo copyWith(void Function(SessionInfo) updates) =>
      super.copyWith((message) => updates(message as SessionInfo))
          as SessionInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SessionInfo() / SessionInfo.new instead')
  static SessionInfo create() => SessionInfo._();
  static $pb.GeneratedMessage $_createMessage() => SessionInfo._();
  @$core.override
  SessionInfo createEmptyInstance() => SessionInfo._();
  @$core.pragma('dart2js:noInline')
  static SessionInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SessionInfo>(
          SessionInfo.$_createMessage);
  static SessionInfo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get node => $_getSZ(1);
  @$pb.TagNumber(2)
  set node($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNode() => $_has(1);
  @$pb.TagNumber(2)
  void clearNode() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get title => $_getSZ(2);
  @$pb.TagNumber(3)
  set title($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTitle() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitle() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get cwd => $_getSZ(3);
  @$pb.TagNumber(4)
  set cwd($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCwd() => $_has(3);
  @$pb.TagNumber(4)
  void clearCwd() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get gitBranch => $_getSZ(4);
  @$pb.TagNumber(5)
  set gitBranch($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasGitBranch() => $_has(4);
  @$pb.TagNumber(5)
  void clearGitBranch() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get createdMs => $_getI64(5);
  @$pb.TagNumber(6)
  set createdMs($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCreatedMs() => $_has(5);
  @$pb.TagNumber(6)
  void clearCreatedMs() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get updatedMs => $_getI64(6);
  @$pb.TagNumber(7)
  set updatedMs($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasUpdatedMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearUpdatedMs() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get messageCount => $_getIZ(7);
  @$pb.TagNumber(8)
  set messageCount($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasMessageCount() => $_has(7);
  @$pb.TagNumber(8)
  void clearMessageCount() => $_clearField(8);

  @$pb.TagNumber(9)
  SessionState get state => $_getN(8);
  @$pb.TagNumber(9)
  set state(SessionState value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasState() => $_has(8);
  @$pb.TagNumber(9)
  void clearState() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get lastPrompt => $_getSZ(9);
  @$pb.TagNumber(10)
  set lastPrompt($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasLastPrompt() => $_has(9);
  @$pb.TagNumber(10)
  void clearLastPrompt() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get claudeVersion => $_getSZ(10);
  @$pb.TagNumber(11)
  set claudeVersion($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasClaudeVersion() => $_has(10);
  @$pb.TagNumber(11)
  void clearClaudeVersion() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get model => $_getSZ(11);
  @$pb.TagNumber(12)
  set model($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasModel() => $_has(11);
  @$pb.TagNumber(12)
  void clearModel() => $_clearField(12);

  /// Filled by the hub from the timeline.
  @$pb.TagNumber(13)
  $pb.PbList<$0.Todo> get todos => $_getList(12);

  @$pb.TagNumber(14)
  $core.double get lastCostUsd => $_getN(13);
  @$pb.TagNumber(14)
  set lastCostUsd($core.double value) => $_setDouble(13, value);
  @$pb.TagNumber(14)
  $core.bool hasLastCostUsd() => $_has(13);
  @$pb.TagNumber(14)
  void clearLastCostUsd() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.String get error => $_getSZ(14);
  @$pb.TagNumber(15)
  set error($core.String value) => $_setString(14, value);
  @$pb.TagNumber(15)
  $core.bool hasError() => $_has(14);
  @$pb.TagNumber(15)
  void clearError() => $_clearField(15);

  @$pb.TagNumber(16)
  SessionHost get host => $_getN(15);
  @$pb.TagNumber(16)
  set host(SessionHost value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasHost() => $_has(15);
  @$pb.TagNumber(16)
  void clearHost() => $_clearField(16);

  /// Command to open the live session in a terminal on its node, if any.
  @$pb.TagNumber(17)
  $core.String get attachCommand => $_getSZ(16);
  @$pb.TagNumber(17)
  set attachCommand($core.String value) => $_setString(16, value);
  @$pb.TagNumber(17)
  $core.bool hasAttachCommand() => $_has(16);
  @$pb.TagNumber(17)
  void clearAttachCommand() => $_clearField(17);

  /// A terminal session the agent can type into anyway (Windows consoles).
  @$pb.TagNumber(18)
  $core.bool get terminalInput => $_getBF(17);
  @$pb.TagNumber(18)
  set terminalInput($core.bool value) => $_setBool(17, value);
  @$pb.TagNumber(18)
  $core.bool hasTerminalInput() => $_has(17);
  @$pb.TagNumber(18)
  void clearTerminalInput() => $_clearField(18);

  /// Set by the user ("mark as done"); kept by the hub across agent updates
  /// and cleared when the session starts working again.
  @$pb.TagNumber(19)
  $core.bool get archived => $_getBF(18);
  @$pb.TagNumber(19)
  set archived($core.bool value) => $_setBool(18, value);
  @$pb.TagNumber(19)
  $core.bool hasArchived() => $_has(18);
  @$pb.TagNumber(19)
  void clearArchived() => $_clearField(19);

  /// Lineage, owned by the hub like archived: the session this one split off
  /// from, the parent's last timeline item at that moment, and how ("fork",
  /// later "branch").
  @$pb.TagNumber(20)
  $core.String get parent => $_getSZ(19);
  @$pb.TagNumber(20)
  set parent($core.String value) => $_setString(19, value);
  @$pb.TagNumber(20)
  $core.bool hasParent() => $_has(19);
  @$pb.TagNumber(20)
  void clearParent() => $_clearField(20);

  @$pb.TagNumber(21)
  $core.String get forkPoint => $_getSZ(20);
  @$pb.TagNumber(21)
  set forkPoint($core.String value) => $_setString(20, value);
  @$pb.TagNumber(21)
  $core.bool hasForkPoint() => $_has(20);
  @$pb.TagNumber(21)
  void clearForkPoint() => $_clearField(21);

  @$pb.TagNumber(22)
  $core.String get lineage => $_getSZ(21);
  @$pb.TagNumber(22)
  set lineage($core.String value) => $_setString(21, value);
  @$pb.TagNumber(22)
  $core.bool hasLineage() => $_has(21);
  @$pb.TagNumber(22)
  void clearLineage() => $_clearField(22);

  /// Runs in its own scratch folder on the hub's machine (a hub session).
  @$pb.TagNumber(23)
  $core.bool get scratch => $_getBF(22);
  @$pb.TagNumber(23)
  set scratch($core.bool value) => $_setBool(22, value);
  @$pb.TagNumber(23)
  $core.bool hasScratch() => $_has(22);
  @$pb.TagNumber(23)
  void clearScratch() => $_clearField(23);

  /// The hub keeps a copy of its transcript, so it can be continued on the
  /// hub's machine when its own machine is closed or offline.
  @$pb.TagNumber(24)
  $core.bool get global => $_getBF(23);
  @$pb.TagNumber(24)
  set global($core.bool value) => $_setBool(23, value);
  @$pb.TagNumber(24)
  $core.bool hasGlobal() => $_has(23);
  @$pb.TagNumber(24)
  void clearGlobal() => $_clearField(24);

  /// The codebase its folder belongs to, and the snapshot the hub took of it
  /// for this session (set on forks); see docs/plans/plan.md#codebases-on-the-hub.
  @$pb.TagNumber(25)
  $core.String get codebase => $_getSZ(24);
  @$pb.TagNumber(25)
  set codebase($core.String value) => $_setString(24, value);
  @$pb.TagNumber(25)
  $core.bool hasCodebase() => $_has(24);
  @$pb.TagNumber(25)
  void clearCodebase() => $_clearField(25);

  @$pb.TagNumber(26)
  $core.String get snapshot => $_getSZ(25);
  @$pb.TagNumber(26)
  set snapshot($core.String value) => $_setString(25, value);
  @$pb.TagNumber(26)
  $core.bool hasSnapshot() => $_has(25);
  @$pb.TagNumber(26)
  void clearSnapshot() => $_clearField(26);

  /// Claude Code's permission mode: default, acceptEdits, plan or auto. From
  /// the transcript, or set from an app; empty when not known yet.
  @$pb.TagNumber(27)
  $core.String get permissionMode => $_getSZ(26);
  @$pb.TagNumber(27)
  set permissionMode($core.String value) => $_setString(26, value);
  @$pb.TagNumber(27)
  $core.bool hasPermissionMode() => $_has(26);
  @$pb.TagNumber(27)
  void clearPermissionMode() => $_clearField(27);

  /// A mode set for a while: when the hub puts mode_revert_to back.
  @$pb.TagNumber(28)
  $fixnum.Int64 get modeRevertMs => $_getI64(27);
  @$pb.TagNumber(28)
  set modeRevertMs($fixnum.Int64 value) => $_setInt64(27, value);
  @$pb.TagNumber(28)
  $core.bool hasModeRevertMs() => $_has(27);
  @$pb.TagNumber(28)
  void clearModeRevertMs() => $_clearField(28);

  @$pb.TagNumber(29)
  $core.String get modeRevertTo => $_getSZ(28);
  @$pb.TagNumber(29)
  set modeRevertTo($core.String value) => $_setString(28, value);
  @$pb.TagNumber(29)
  $core.bool hasModeRevertTo() => $_has(28);
  @$pb.TagNumber(29)
  void clearModeRevertTo() => $_clearField(29);

  /// The hub's latest backup of the transcript: when, and how big.
  @$pb.TagNumber(30)
  $fixnum.Int64 get backedUpMs => $_getI64(29);
  @$pb.TagNumber(30)
  set backedUpMs($fixnum.Int64 value) => $_setInt64(29, value);
  @$pb.TagNumber(30)
  $core.bool hasBackedUpMs() => $_has(29);
  @$pb.TagNumber(30)
  void clearBackedUpMs() => $_clearField(30);

  @$pb.TagNumber(31)
  $fixnum.Int64 get backedUpBytes => $_getI64(30);
  @$pb.TagNumber(31)
  set backedUpBytes($fixnum.Int64 value) => $_setInt64(30, value);
  @$pb.TagNumber(31)
  $core.bool hasBackedUpBytes() => $_has(30);
  @$pb.TagNumber(31)
  void clearBackedUpBytes() => $_clearField(31);

  /// The user who started it, or whose device it is when the hub found it
  /// there; set by the hub.
  @$pb.TagNumber(32)
  $core.String get owner => $_getSZ(31);
  @$pb.TagNumber(32)
  set owner($core.String value) => $_setString(31, value);
  @$pb.TagNumber(32)
  $core.bool hasOwner() => $_has(31);
  @$pb.TagNumber(32)
  void clearOwner() => $_clearField(32);

  /// The core profile that launched it, and its place in a chat's work.
  @$pb.TagNumber(33)
  $core.String get profile => $_getSZ(32);
  @$pb.TagNumber(33)
  set profile($core.String value) => $_setString(32, value);
  @$pb.TagNumber(33)
  $core.bool hasProfile() => $_has(32);
  @$pb.TagNumber(33)
  void clearProfile() => $_clearField(33);

  @$pb.TagNumber(34)
  $core.String get taskRole => $_getSZ(33);
  @$pb.TagNumber(34)
  set taskRole($core.String value) => $_setString(33, value);
  @$pb.TagNumber(34)
  $core.bool hasTaskRole() => $_has(33);
  @$pb.TagNumber(34)
  void clearTaskRole() => $_clearField(34);

  /// The chat task this session was delegated for, when it is a sub-agent.
  @$pb.TagNumber(35)
  $core.String get parentTask => $_getSZ(34);
  @$pb.TagNumber(35)
  set parentTask($core.String value) => $_setString(34, value);
  @$pb.TagNumber(35)
  $core.bool hasParentTask() => $_has(34);
  @$pb.TagNumber(35)
  void clearParentTask() => $_clearField(35);
}

/// A core-owned engine profile. The hub resolves it and sends it to the agent,
/// so per-device commands and token policy stay outside the client.
class AgentProfile extends $pb.GeneratedMessage {
  factory AgentProfile({
    $core.String? id,
    $core.String? kind,
    $core.String? command,
    $core.String? model,
    $core.Iterable<$core.String>? args,
    $core.String? statusProtocol,
    $core.Iterable<$core.String>? capabilities,
    $core.String? budgetPolicy,
    $core.int? contextWindow,
    $core.bool? freeTier,
    $core.int? userRank,
    $core.String? description,
    $core.String? provider,
  }) {
    final result = AgentProfile._();
    if (id != null) result.id = id;
    if (kind != null) result.kind = kind;
    if (command != null) result.command = command;
    if (model != null) result.model = model;
    if (args != null) result.args.addAll(args);
    if (statusProtocol != null) result.statusProtocol = statusProtocol;
    if (capabilities != null) result.capabilities.addAll(capabilities);
    if (budgetPolicy != null) result.budgetPolicy = budgetPolicy;
    if (contextWindow != null) result.contextWindow = contextWindow;
    if (freeTier != null) result.freeTier = freeTier;
    if (userRank != null) result.userRank = userRank;
    if (description != null) result.description = description;
    if (provider != null) result.provider = provider;
    return result;
  }

  AgentProfile._();

  factory AgentProfile.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentProfile()..mergeFromBuffer(data, registry);
  factory AgentProfile.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentProfile()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgentProfile',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: AgentProfile.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'kind')
    ..aOS(3, _omitFieldNames ? '' : 'command')
    ..aOS(4, _omitFieldNames ? '' : 'model')
    ..pPS(5, _omitFieldNames ? '' : 'args')
    ..aOS(6, _omitFieldNames ? '' : 'statusProtocol')
    ..pPS(7, _omitFieldNames ? '' : 'capabilities')
    ..aOS(8, _omitFieldNames ? '' : 'budgetPolicy')
    ..aI(9, _omitFieldNames ? '' : 'contextWindow')
    ..aOB(10, _omitFieldNames ? '' : 'freeTier')
    ..aI(11, _omitFieldNames ? '' : 'userRank')
    ..aOS(12, _omitFieldNames ? '' : 'description')
    ..aOS(13, _omitFieldNames ? '' : 'provider')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentProfile clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentProfile copyWith(void Function(AgentProfile) updates) =>
      super.copyWith((message) => updates(message as AgentProfile))
          as AgentProfile;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AgentProfile() / AgentProfile.new instead')
  static AgentProfile create() => AgentProfile._();
  static $pb.GeneratedMessage $_createMessage() => AgentProfile._();
  @$core.override
  AgentProfile createEmptyInstance() => AgentProfile._();
  @$core.pragma('dart2js:noInline')
  static AgentProfile getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AgentProfile>(
          AgentProfile.$_createMessage);
  static AgentProfile? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  /// "main" or "subagent".
  @$pb.TagNumber(2)
  $core.String get kind => $_getSZ(1);
  @$pb.TagNumber(2)
  set kind($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearKind() => $_clearField(2);

  /// Command on an agent machine, e.g. claude, agy or opencode.
  @$pb.TagNumber(3)
  $core.String get command => $_getSZ(2);
  @$pb.TagNumber(3)
  set command($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCommand() => $_has(2);
  @$pb.TagNumber(3)
  void clearCommand() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get model => $_getSZ(3);
  @$pb.TagNumber(4)
  set model($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasModel() => $_has(3);
  @$pb.TagNumber(4)
  void clearModel() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<$core.String> get args => $_getList(4);

  /// "claude_stream" for Claude's stream-json, or "line" for plain output.
  @$pb.TagNumber(6)
  $core.String get statusProtocol => $_getSZ(5);
  @$pb.TagNumber(6)
  set statusProtocol($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasStatusProtocol() => $_has(5);
  @$pb.TagNumber(6)
  void clearStatusProtocol() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<$core.String> get capabilities => $_getList(6);

  @$pb.TagNumber(8)
  $core.String get budgetPolicy => $_getSZ(7);
  @$pb.TagNumber(8)
  set budgetPolicy($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasBudgetPolicy() => $_has(7);
  @$pb.TagNumber(8)
  void clearBudgetPolicy() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get contextWindow => $_getIZ(8);
  @$pb.TagNumber(9)
  set contextWindow($core.int value) => $_setSignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasContextWindow() => $_has(8);
  @$pb.TagNumber(9)
  void clearContextWindow() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.bool get freeTier => $_getBF(9);
  @$pb.TagNumber(10)
  set freeTier($core.bool value) => $_setBool(9, value);
  @$pb.TagNumber(10)
  $core.bool hasFreeTier() => $_has(9);
  @$pb.TagNumber(10)
  void clearFreeTier() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.int get userRank => $_getIZ(10);
  @$pb.TagNumber(11)
  set userRank($core.int value) => $_setSignedInt32(10, value);
  @$pb.TagNumber(11)
  $core.bool hasUserRank() => $_has(10);
  @$pb.TagNumber(11)
  void clearUserRank() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get description => $_getSZ(11);
  @$pb.TagNumber(12)
  set description($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasDescription() => $_has(11);
  @$pb.TagNumber(12)
  void clearDescription() => $_clearField(12);

  /// The provider whose budget this profile draws from, when it has one.
  @$pb.TagNumber(13)
  $core.String get provider => $_getSZ(12);
  @$pb.TagNumber(13)
  set provider($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasProvider() => $_has(12);
  @$pb.TagNumber(13)
  void clearProvider() => $_clearField(13);
}

class AgentProfileList extends $pb.GeneratedMessage {
  factory AgentProfileList({
    $core.Iterable<AgentProfile>? profiles,
  }) {
    final result = AgentProfileList._();
    if (profiles != null) result.profiles.addAll(profiles);
    return result;
  }

  AgentProfileList._();

  factory AgentProfileList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentProfileList()..mergeFromBuffer(data, registry);
  factory AgentProfileList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentProfileList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgentProfileList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: AgentProfileList.$_createMessage)
    ..pPM<AgentProfile>(1, _omitFieldNames ? '' : 'profiles',
        subBuilder: AgentProfile.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentProfileList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentProfileList copyWith(void Function(AgentProfileList) updates) =>
      super.copyWith((message) => updates(message as AgentProfileList))
          as AgentProfileList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AgentProfileList() / AgentProfileList.new instead')
  static AgentProfileList create() => AgentProfileList._();
  static $pb.GeneratedMessage $_createMessage() => AgentProfileList._();
  @$core.override
  AgentProfileList createEmptyInstance() => AgentProfileList._();
  @$core.pragma('dart2js:noInline')
  static AgentProfileList getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AgentProfileList>(
          AgentProfileList.$_createMessage);
  static AgentProfileList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<AgentProfile> get profiles => $_getList(0);
}

/// A session no longer exists on its node (its transcript was deleted).
class SessionRemoved extends $pb.GeneratedMessage {
  factory SessionRemoved({
    $core.String? session,
  }) {
    final result = SessionRemoved._();
    if (session != null) result.session = session;
    return result;
  }

  SessionRemoved._();

  factory SessionRemoved.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionRemoved()..mergeFromBuffer(data, registry);
  factory SessionRemoved.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionRemoved()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionRemoved',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: SessionRemoved.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionRemoved clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionRemoved copyWith(void Function(SessionRemoved) updates) =>
      super.copyWith((message) => updates(message as SessionRemoved))
          as SessionRemoved;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SessionRemoved() / SessionRemoved.new instead')
  static SessionRemoved create() => SessionRemoved._();
  static $pb.GeneratedMessage $_createMessage() => SessionRemoved._();
  @$core.override
  SessionRemoved createEmptyInstance() => SessionRemoved._();
  @$core.pragma('dart2js:noInline')
  static SessionRemoved getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SessionRemoved>(
          SessionRemoved.$_createMessage);
  static SessionRemoved? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);
}

class TimelineUpdate extends $pb.GeneratedMessage {
  factory TimelineUpdate({
    $core.String? session,
    $core.Iterable<$0.TimelineItem>? items,
  }) {
    final result = TimelineUpdate._();
    if (session != null) result.session = session;
    if (items != null) result.items.addAll(items);
    return result;
  }

  TimelineUpdate._();

  factory TimelineUpdate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TimelineUpdate()..mergeFromBuffer(data, registry);
  factory TimelineUpdate.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TimelineUpdate()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TimelineUpdate',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: TimelineUpdate.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..pPM<$0.TimelineItem>(2, _omitFieldNames ? '' : 'items',
        subBuilder: $0.TimelineItem.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TimelineUpdate clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TimelineUpdate copyWith(void Function(TimelineUpdate) updates) =>
      super.copyWith((message) => updates(message as TimelineUpdate))
          as TimelineUpdate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TimelineUpdate() / TimelineUpdate.new instead')
  static TimelineUpdate create() => TimelineUpdate._();
  static $pb.GeneratedMessage $_createMessage() => TimelineUpdate._();
  @$core.override
  TimelineUpdate createEmptyInstance() => TimelineUpdate._();
  @$core.pragma('dart2js:noInline')
  static TimelineUpdate getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TimelineUpdate>(
          TimelineUpdate.$_createMessage);
  static TimelineUpdate? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$0.TimelineItem> get items => $_getList(1);
}

/// Response of GET /api/v1/sessions/{id}/timeline.
class TimelinePage extends $pb.GeneratedMessage {
  factory TimelinePage({
    $core.String? session,
    $core.Iterable<$0.TimelineItem>? items,
    $fixnum.Int64? seq,
  }) {
    final result = TimelinePage._();
    if (session != null) result.session = session;
    if (items != null) result.items.addAll(items);
    if (seq != null) result.seq = seq;
    return result;
  }

  TimelinePage._();

  factory TimelinePage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TimelinePage()..mergeFromBuffer(data, registry);
  factory TimelinePage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TimelinePage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TimelinePage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: TimelinePage.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..pPM<$0.TimelineItem>(2, _omitFieldNames ? '' : 'items',
        subBuilder: $0.TimelineItem.$_createMessage)
    ..a<$fixnum.Int64>(3, _omitFieldNames ? '' : 'seq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TimelinePage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TimelinePage copyWith(void Function(TimelinePage) updates) =>
      super.copyWith((message) => updates(message as TimelinePage))
          as TimelinePage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TimelinePage() / TimelinePage.new instead')
  static TimelinePage create() => TimelinePage._();
  static $pb.GeneratedMessage $_createMessage() => TimelinePage._();
  @$core.override
  TimelinePage createEmptyInstance() => TimelinePage._();
  @$core.pragma('dart2js:noInline')
  static TimelinePage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TimelinePage>(
          TimelinePage.$_createMessage);
  static TimelinePage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);

  /// Ordered by ord.
  @$pb.TagNumber(2)
  $pb.PbList<$0.TimelineItem> get items => $_getList(1);

  /// The session's latest seq. Subscribe with it as after_seq to receive
  /// only later changes; if it is lower than a cached seq, the hub was reset.
  @$pb.TagNumber(3)
  $fixnum.Int64 get seq => $_getI64(2);
  @$pb.TagNumber(3)
  set seq($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSeq() => $_has(2);
  @$pb.TagNumber(3)
  void clearSeq() => $_clearField(3);
}

class ApprovalRequest extends $pb.GeneratedMessage {
  factory ApprovalRequest({
    $core.String? approvalId,
    $core.String? session,
    $core.String? node,
    $core.String? toolName,
    $core.String? inputJson,
    $core.String? description,
    $fixnum.Int64? createdMs,
    $0.ToolCard? preview,
    ApprovalRequest_Kind? kind,
    $core.Iterable<$core.String>? options,
    $core.int? selected,
    $core.String? screen,
  }) {
    final result = ApprovalRequest._();
    if (approvalId != null) result.approvalId = approvalId;
    if (session != null) result.session = session;
    if (node != null) result.node = node;
    if (toolName != null) result.toolName = toolName;
    if (inputJson != null) result.inputJson = inputJson;
    if (description != null) result.description = description;
    if (createdMs != null) result.createdMs = createdMs;
    if (preview != null) result.preview = preview;
    if (kind != null) result.kind = kind;
    if (options != null) result.options.addAll(options);
    if (selected != null) result.selected = selected;
    if (screen != null) result.screen = screen;
    return result;
  }

  ApprovalRequest._();

  factory ApprovalRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApprovalRequest()..mergeFromBuffer(data, registry);
  factory ApprovalRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApprovalRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ApprovalRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: ApprovalRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'approvalId')
    ..aOS(2, _omitFieldNames ? '' : 'session')
    ..aOS(3, _omitFieldNames ? '' : 'node')
    ..aOS(4, _omitFieldNames ? '' : 'toolName')
    ..aOS(5, _omitFieldNames ? '' : 'inputJson')
    ..aOS(6, _omitFieldNames ? '' : 'description')
    ..aInt64(7, _omitFieldNames ? '' : 'createdMs')
    ..aOM<$0.ToolCard>(8, _omitFieldNames ? '' : 'preview',
        subBuilder: $0.ToolCard.$_createMessage)
    ..aE<ApprovalRequest_Kind>(9, _omitFieldNames ? '' : 'kind',
        enumValues: ApprovalRequest_Kind.values)
    ..pPS(10, _omitFieldNames ? '' : 'options')
    ..aI(11, _omitFieldNames ? '' : 'selected')
    ..aOS(12, _omitFieldNames ? '' : 'screen')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApprovalRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApprovalRequest copyWith(void Function(ApprovalRequest) updates) =>
      super.copyWith((message) => updates(message as ApprovalRequest))
          as ApprovalRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ApprovalRequest() / ApprovalRequest.new instead')
  static ApprovalRequest create() => ApprovalRequest._();
  static $pb.GeneratedMessage $_createMessage() => ApprovalRequest._();
  @$core.override
  ApprovalRequest createEmptyInstance() => ApprovalRequest._();
  @$core.pragma('dart2js:noInline')
  static ApprovalRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ApprovalRequest>(
          ApprovalRequest.$_createMessage);
  static ApprovalRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get approvalId => $_getSZ(0);
  @$pb.TagNumber(1)
  set approvalId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasApprovalId() => $_has(0);
  @$pb.TagNumber(1)
  void clearApprovalId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get session => $_getSZ(1);
  @$pb.TagNumber(2)
  set session($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSession() => $_has(1);
  @$pb.TagNumber(2)
  void clearSession() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get node => $_getSZ(2);
  @$pb.TagNumber(3)
  set node($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasNode() => $_has(2);
  @$pb.TagNumber(3)
  void clearNode() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get toolName => $_getSZ(3);
  @$pb.TagNumber(4)
  set toolName($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasToolName() => $_has(3);
  @$pb.TagNumber(4)
  void clearToolName() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get inputJson => $_getSZ(4);
  @$pb.TagNumber(5)
  set inputJson($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasInputJson() => $_has(4);
  @$pb.TagNumber(5)
  void clearInputJson() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get description => $_getSZ(5);
  @$pb.TagNumber(6)
  set description($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDescription() => $_has(5);
  @$pb.TagNumber(6)
  void clearDescription() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get createdMs => $_getI64(6);
  @$pb.TagNumber(7)
  set createdMs($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasCreatedMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearCreatedMs() => $_clearField(7);

  /// The tool rendered as a card, for the approval sheet.
  @$pb.TagNumber(8)
  $0.ToolCard get preview => $_getN(7);
  @$pb.TagNumber(8)
  set preview($0.ToolCard value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasPreview() => $_has(7);
  @$pb.TagNumber(8)
  void clearPreview() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.ToolCard ensurePreview() => $_ensure(7);

  @$pb.TagNumber(9)
  ApprovalRequest_Kind get kind => $_getN(8);
  @$pb.TagNumber(9)
  set kind(ApprovalRequest_Kind value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasKind() => $_has(8);
  @$pb.TagNumber(9)
  void clearKind() => $_clearField(9);

  /// KIND_PROMPT: the dialog's choices in screen order, which one the cursor
  /// is on (0-based), and the screen it was read from.
  @$pb.TagNumber(10)
  $pb.PbList<$core.String> get options => $_getList(9);

  @$pb.TagNumber(11)
  $core.int get selected => $_getIZ(10);
  @$pb.TagNumber(11)
  set selected($core.int value) => $_setSignedInt32(10, value);
  @$pb.TagNumber(11)
  $core.bool hasSelected() => $_has(10);
  @$pb.TagNumber(11)
  void clearSelected() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get screen => $_getSZ(11);
  @$pb.TagNumber(12)
  set screen($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasScreen() => $_has(11);
  @$pb.TagNumber(12)
  void clearScreen() => $_clearField(12);
}

class ApprovalDecision extends $pb.GeneratedMessage {
  factory ApprovalDecision({
    $core.String? approvalId,
    Decision? decision,
    $core.String? message,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? answers,
    $core.int? option,
  }) {
    final result = ApprovalDecision._();
    if (approvalId != null) result.approvalId = approvalId;
    if (decision != null) result.decision = decision;
    if (message != null) result.message = message;
    if (answers != null) result.answers.addEntries(answers);
    if (option != null) result.option = option;
    return result;
  }

  ApprovalDecision._();

  factory ApprovalDecision.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApprovalDecision()..mergeFromBuffer(data, registry);
  factory ApprovalDecision.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApprovalDecision()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ApprovalDecision',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: ApprovalDecision.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'approvalId')
    ..aE<Decision>(2, _omitFieldNames ? '' : 'decision',
        enumValues: Decision.values)
    ..aOS(3, _omitFieldNames ? '' : 'message')
    ..m<$core.String, $core.String>(4, _omitFieldNames ? '' : 'answers',
        entryClassName: 'ApprovalDecision.AnswersEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('tether.v1'))
    ..aI(5, _omitFieldNames ? '' : 'option')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApprovalDecision clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApprovalDecision copyWith(void Function(ApprovalDecision) updates) =>
      super.copyWith((message) => updates(message as ApprovalDecision))
          as ApprovalDecision;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ApprovalDecision() / ApprovalDecision.new instead')
  static ApprovalDecision create() => ApprovalDecision._();
  static $pb.GeneratedMessage $_createMessage() => ApprovalDecision._();
  @$core.override
  ApprovalDecision createEmptyInstance() => ApprovalDecision._();
  @$core.pragma('dart2js:noInline')
  static ApprovalDecision getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ApprovalDecision>(
          ApprovalDecision.$_createMessage);
  static ApprovalDecision? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get approvalId => $_getSZ(0);
  @$pb.TagNumber(1)
  set approvalId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasApprovalId() => $_has(0);
  @$pb.TagNumber(1)
  void clearApprovalId() => $_clearField(1);

  @$pb.TagNumber(2)
  Decision get decision => $_getN(1);
  @$pb.TagNumber(2)
  set decision(Decision value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasDecision() => $_has(1);
  @$pb.TagNumber(2)
  void clearDecision() => $_clearField(2);

  /// Shown to Claude when denying.
  @$pb.TagNumber(3)
  $core.String get message => $_getSZ(2);
  @$pb.TagNumber(3)
  set message($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMessage() => $_has(2);
  @$pb.TagNumber(3)
  void clearMessage() => $_clearField(3);

  /// For a question: each question's text to the chosen option labels, joined
  /// with ", ", or the user's own words.
  @$pb.TagNumber(4)
  $pb.PbMap<$core.String, $core.String> get answers => $_getMap(3);

  /// For a prompt: the chosen option, 1-based. 0 with ALLOW takes the one the
  /// cursor is on; DENY presses Esc.
  @$pb.TagNumber(5)
  $core.int get option => $_getIZ(4);
  @$pb.TagNumber(5)
  set option($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasOption() => $_has(4);
  @$pb.TagNumber(5)
  void clearOption() => $_clearField(5);
}

class ApprovalResolved extends $pb.GeneratedMessage {
  factory ApprovalResolved({
    $core.String? approvalId,
    $core.String? session,
    Decision? decision,
    $core.String? by,
  }) {
    final result = ApprovalResolved._();
    if (approvalId != null) result.approvalId = approvalId;
    if (session != null) result.session = session;
    if (decision != null) result.decision = decision;
    if (by != null) result.by = by;
    return result;
  }

  ApprovalResolved._();

  factory ApprovalResolved.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApprovalResolved()..mergeFromBuffer(data, registry);
  factory ApprovalResolved.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ApprovalResolved()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ApprovalResolved',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: ApprovalResolved.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'approvalId')
    ..aOS(2, _omitFieldNames ? '' : 'session')
    ..aE<Decision>(3, _omitFieldNames ? '' : 'decision',
        enumValues: Decision.values)
    ..aOS(4, _omitFieldNames ? '' : 'by')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApprovalResolved clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApprovalResolved copyWith(void Function(ApprovalResolved) updates) =>
      super.copyWith((message) => updates(message as ApprovalResolved))
          as ApprovalResolved;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ApprovalResolved() / ApprovalResolved.new instead')
  static ApprovalResolved create() => ApprovalResolved._();
  static $pb.GeneratedMessage $_createMessage() => ApprovalResolved._();
  @$core.override
  ApprovalResolved createEmptyInstance() => ApprovalResolved._();
  @$core.pragma('dart2js:noInline')
  static ApprovalResolved getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ApprovalResolved>(
          ApprovalResolved.$_createMessage);
  static ApprovalResolved? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get approvalId => $_getSZ(0);
  @$pb.TagNumber(1)
  set approvalId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasApprovalId() => $_has(0);
  @$pb.TagNumber(1)
  void clearApprovalId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get session => $_getSZ(1);
  @$pb.TagNumber(2)
  set session($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSession() => $_has(1);
  @$pb.TagNumber(2)
  void clearSession() => $_clearField(2);

  @$pb.TagNumber(3)
  Decision get decision => $_getN(2);
  @$pb.TagNumber(3)
  set decision(Decision value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasDecision() => $_has(2);
  @$pb.TagNumber(3)
  void clearDecision() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get by => $_getSZ(3);
  @$pb.TagNumber(4)
  set by($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasBy() => $_has(3);
  @$pb.TagNumber(4)
  void clearBy() => $_clearField(4);
}

class ClientPresence extends $pb.GeneratedMessage {
  factory ClientPresence({
    $core.bool? active,
  }) {
    final result = ClientPresence._();
    if (active != null) result.active = active;
    return result;
  }

  ClientPresence._();

  factory ClientPresence.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClientPresence()..mergeFromBuffer(data, registry);
  factory ClientPresence.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClientPresence()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ClientPresence',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: ClientPresence.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'active')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClientPresence clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClientPresence copyWith(void Function(ClientPresence) updates) =>
      super.copyWith((message) => updates(message as ClientPresence))
          as ClientPresence;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ClientPresence() / ClientPresence.new instead')
  static ClientPresence create() => ClientPresence._();
  static $pb.GeneratedMessage $_createMessage() => ClientPresence._();
  @$core.override
  ClientPresence createEmptyInstance() => ClientPresence._();
  @$core.pragma('dart2js:noInline')
  static ClientPresence getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ClientPresence>(
          ClientPresence.$_createMessage);
  static ClientPresence? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get active => $_getBF(0);
  @$pb.TagNumber(1)
  set active($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasActive() => $_has(0);
  @$pb.TagNumber(1)
  void clearActive() => $_clearField(1);
}

class ClientHello extends $pb.GeneratedMessage {
  factory ClientHello({
    $core.String? token,
    $core.String? clientName,
    $core.String? platform,
    $core.String? appVersion,
  }) {
    final result = ClientHello._();
    if (token != null) result.token = token;
    if (clientName != null) result.clientName = clientName;
    if (platform != null) result.platform = platform;
    if (appVersion != null) result.appVersion = appVersion;
    return result;
  }

  ClientHello._();

  factory ClientHello.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClientHello()..mergeFromBuffer(data, registry);
  factory ClientHello.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClientHello()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ClientHello',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: ClientHello.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'token')
    ..aOS(2, _omitFieldNames ? '' : 'clientName')
    ..aOS(3, _omitFieldNames ? '' : 'platform')
    ..aOS(4, _omitFieldNames ? '' : 'appVersion')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClientHello clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClientHello copyWith(void Function(ClientHello) updates) =>
      super.copyWith((message) => updates(message as ClientHello))
          as ClientHello;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ClientHello() / ClientHello.new instead')
  static ClientHello create() => ClientHello._();
  static $pb.GeneratedMessage $_createMessage() => ClientHello._();
  @$core.override
  ClientHello createEmptyInstance() => ClientHello._();
  @$core.pragma('dart2js:noInline')
  static ClientHello getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ClientHello>(
          ClientHello.$_createMessage);
  static ClientHello? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get token => $_getSZ(0);
  @$pb.TagNumber(1)
  set token($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasToken() => $_has(0);
  @$pb.TagNumber(1)
  void clearToken() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get clientName => $_getSZ(1);
  @$pb.TagNumber(2)
  set clientName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasClientName() => $_has(1);
  @$pb.TagNumber(2)
  void clearClientName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get platform => $_getSZ(2);
  @$pb.TagNumber(3)
  set platform($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPlatform() => $_has(2);
  @$pb.TagNumber(3)
  void clearPlatform() => $_clearField(3);

  /// The app's version, for the devices screen's update check.
  @$pb.TagNumber(4)
  $core.String get appVersion => $_getSZ(3);
  @$pb.TagNumber(4)
  set appVersion($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAppVersion() => $_has(3);
  @$pb.TagNumber(4)
  void clearAppVersion() => $_clearField(4);
}

/// An app connected to the hub right now. GET /api/v1/clients.
class ConnectedClient extends $pb.GeneratedMessage {
  factory ConnectedClient({
    $core.String? name,
    $core.String? platform,
    $core.String? appVersion,
    $core.String? deviceId,
    $core.String? ip,
    $fixnum.Int64? connectedMs,
  }) {
    final result = ConnectedClient._();
    if (name != null) result.name = name;
    if (platform != null) result.platform = platform;
    if (appVersion != null) result.appVersion = appVersion;
    if (deviceId != null) result.deviceId = deviceId;
    if (ip != null) result.ip = ip;
    if (connectedMs != null) result.connectedMs = connectedMs;
    return result;
  }

  ConnectedClient._();

  factory ConnectedClient.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ConnectedClient()..mergeFromBuffer(data, registry);
  factory ConnectedClient.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ConnectedClient()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ConnectedClient',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: ConnectedClient.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'platform')
    ..aOS(3, _omitFieldNames ? '' : 'appVersion')
    ..aOS(4, _omitFieldNames ? '' : 'deviceId')
    ..aOS(5, _omitFieldNames ? '' : 'ip')
    ..aInt64(6, _omitFieldNames ? '' : 'connectedMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConnectedClient clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConnectedClient copyWith(void Function(ConnectedClient) updates) =>
      super.copyWith((message) => updates(message as ConnectedClient))
          as ConnectedClient;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ConnectedClient() / ConnectedClient.new instead')
  static ConnectedClient create() => ConnectedClient._();
  static $pb.GeneratedMessage $_createMessage() => ConnectedClient._();
  @$core.override
  ConnectedClient createEmptyInstance() => ConnectedClient._();
  @$core.pragma('dart2js:noInline')
  static ConnectedClient getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ConnectedClient>(
          ConnectedClient.$_createMessage);
  static ConnectedClient? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get platform => $_getSZ(1);
  @$pb.TagNumber(2)
  set platform($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPlatform() => $_has(1);
  @$pb.TagNumber(2)
  void clearPlatform() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get appVersion => $_getSZ(2);
  @$pb.TagNumber(3)
  set appVersion($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAppVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearAppVersion() => $_clearField(3);

  /// Its paired device id; empty for the admin token or a trusted tailnet.
  @$pb.TagNumber(4)
  $core.String get deviceId => $_getSZ(3);
  @$pb.TagNumber(4)
  set deviceId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDeviceId() => $_has(3);
  @$pb.TagNumber(4)
  void clearDeviceId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get ip => $_getSZ(4);
  @$pb.TagNumber(5)
  set ip($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasIp() => $_has(4);
  @$pb.TagNumber(5)
  void clearIp() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get connectedMs => $_getI64(5);
  @$pb.TagNumber(6)
  set connectedMs($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasConnectedMs() => $_has(5);
  @$pb.TagNumber(6)
  void clearConnectedMs() => $_clearField(6);
}

class ClientList extends $pb.GeneratedMessage {
  factory ClientList({
    $core.Iterable<ConnectedClient>? clients,
  }) {
    final result = ClientList._();
    if (clients != null) result.clients.addAll(clients);
    return result;
  }

  ClientList._();

  factory ClientList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClientList()..mergeFromBuffer(data, registry);
  factory ClientList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ClientList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ClientList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: ClientList.$_createMessage)
    ..pPM<ConnectedClient>(1, _omitFieldNames ? '' : 'clients',
        subBuilder: ConnectedClient.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClientList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClientList copyWith(void Function(ClientList) updates) =>
      super.copyWith((message) => updates(message as ClientList)) as ClientList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ClientList() / ClientList.new instead')
  static ClientList create() => ClientList._();
  static $pb.GeneratedMessage $_createMessage() => ClientList._();
  @$core.override
  ClientList createEmptyInstance() => ClientList._();
  @$core.pragma('dart2js:noInline')
  static ClientList getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ClientList>(ClientList.$_createMessage);
  static ClientList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<ConnectedClient> get clients => $_getList(0);
}

class Subscribe extends $pb.GeneratedMessage {
  factory Subscribe({
    $core.String? session,
    $fixnum.Int64? afterSeq,
  }) {
    final result = Subscribe._();
    if (session != null) result.session = session;
    if (afterSeq != null) result.afterSeq = afterSeq;
    return result;
  }

  Subscribe._();

  factory Subscribe.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Subscribe()..mergeFromBuffer(data, registry);
  factory Subscribe.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Subscribe()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Subscribe',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: Subscribe.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'afterSeq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Subscribe clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Subscribe copyWith(void Function(Subscribe) updates) =>
      super.copyWith((message) => updates(message as Subscribe)) as Subscribe;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Subscribe() / Subscribe.new instead')
  static Subscribe create() => Subscribe._();
  static $pb.GeneratedMessage $_createMessage() => Subscribe._();
  @$core.override
  Subscribe createEmptyInstance() => Subscribe._();
  @$core.pragma('dart2js:noInline')
  static Subscribe getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Subscribe>(Subscribe.$_createMessage);
  static Subscribe? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);

  /// Replay items with seq greater than this; 0 replays everything.
  @$pb.TagNumber(2)
  $fixnum.Int64 get afterSeq => $_getI64(1);
  @$pb.TagNumber(2)
  set afterSeq($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAfterSeq() => $_has(1);
  @$pb.TagNumber(2)
  void clearAfterSeq() => $_clearField(2);
}

class Unsubscribe extends $pb.GeneratedMessage {
  factory Unsubscribe({
    $core.String? session,
  }) {
    final result = Unsubscribe._();
    if (session != null) result.session = session;
    return result;
  }

  Unsubscribe._();

  factory Unsubscribe.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Unsubscribe()..mergeFromBuffer(data, registry);
  factory Unsubscribe.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Unsubscribe()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Unsubscribe',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: Unsubscribe.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Unsubscribe clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Unsubscribe copyWith(void Function(Unsubscribe) updates) =>
      super.copyWith((message) => updates(message as Unsubscribe))
          as Unsubscribe;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Unsubscribe() / Unsubscribe.new instead')
  static Unsubscribe create() => Unsubscribe._();
  static $pb.GeneratedMessage $_createMessage() => Unsubscribe._();
  @$core.override
  Unsubscribe createEmptyInstance() => Unsubscribe._();
  @$core.pragma('dart2js:noInline')
  static Unsubscribe getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Unsubscribe>(
          Unsubscribe.$_createMessage);
  static Unsubscribe? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);
}

class CreateSession extends $pb.GeneratedMessage {
  factory CreateSession({
    $core.String? node,
    $core.String? cwd,
    $core.String? prompt,
    $core.String? model,
    $core.String? permissionMode,
    $core.String? name,
    $core.bool? createCwd,
    $core.Iterable<$core.String>? attachments,
    $core.bool? scratch,
    $core.String? profile,
    $core.String? taskRole,
    $core.String? parentTask,
    $core.String? capability,
  }) {
    final result = CreateSession._();
    if (node != null) result.node = node;
    if (cwd != null) result.cwd = cwd;
    if (prompt != null) result.prompt = prompt;
    if (model != null) result.model = model;
    if (permissionMode != null) result.permissionMode = permissionMode;
    if (name != null) result.name = name;
    if (createCwd != null) result.createCwd = createCwd;
    if (attachments != null) result.attachments.addAll(attachments);
    if (scratch != null) result.scratch = scratch;
    if (profile != null) result.profile = profile;
    if (taskRole != null) result.taskRole = taskRole;
    if (parentTask != null) result.parentTask = parentTask;
    if (capability != null) result.capability = capability;
    return result;
  }

  CreateSession._();

  factory CreateSession.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateSession()..mergeFromBuffer(data, registry);
  factory CreateSession.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateSession()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateSession',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: CreateSession.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'node')
    ..aOS(2, _omitFieldNames ? '' : 'cwd')
    ..aOS(3, _omitFieldNames ? '' : 'prompt')
    ..aOS(4, _omitFieldNames ? '' : 'model')
    ..aOS(5, _omitFieldNames ? '' : 'permissionMode')
    ..aOS(6, _omitFieldNames ? '' : 'name')
    ..aOB(7, _omitFieldNames ? '' : 'createCwd')
    ..pPS(8, _omitFieldNames ? '' : 'attachments')
    ..aOB(9, _omitFieldNames ? '' : 'scratch')
    ..aOS(10, _omitFieldNames ? '' : 'profile')
    ..aOS(11, _omitFieldNames ? '' : 'taskRole')
    ..aOS(12, _omitFieldNames ? '' : 'parentTask')
    ..aOS(13, _omitFieldNames ? '' : 'capability')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateSession clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateSession copyWith(void Function(CreateSession) updates) =>
      super.copyWith((message) => updates(message as CreateSession))
          as CreateSession;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CreateSession() / CreateSession.new instead')
  static CreateSession create() => CreateSession._();
  static $pb.GeneratedMessage $_createMessage() => CreateSession._();
  @$core.override
  CreateSession createEmptyInstance() => CreateSession._();
  @$core.pragma('dart2js:noInline')
  static CreateSession getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CreateSession>(
          CreateSession.$_createMessage);
  static CreateSession? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get node => $_getSZ(0);
  @$pb.TagNumber(1)
  set node($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNode() => $_has(0);
  @$pb.TagNumber(1)
  void clearNode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get cwd => $_getSZ(1);
  @$pb.TagNumber(2)
  set cwd($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCwd() => $_has(1);
  @$pb.TagNumber(2)
  void clearCwd() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get prompt => $_getSZ(2);
  @$pb.TagNumber(3)
  set prompt($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPrompt() => $_has(2);
  @$pb.TagNumber(3)
  void clearPrompt() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get model => $_getSZ(3);
  @$pb.TagNumber(4)
  set model($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasModel() => $_has(3);
  @$pb.TagNumber(4)
  void clearModel() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get permissionMode => $_getSZ(4);
  @$pb.TagNumber(5)
  set permissionMode($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasPermissionMode() => $_has(4);
  @$pb.TagNumber(5)
  void clearPermissionMode() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get name => $_getSZ(5);
  @$pb.TagNumber(6)
  set name($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasName() => $_has(5);
  @$pb.TagNumber(6)
  void clearName() => $_clearField(6);

  /// Create cwd first: a new project folder in a workspace.
  @$pb.TagNumber(7)
  $core.bool get createCwd => $_getBF(6);
  @$pb.TagNumber(7)
  set createCwd($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasCreateCwd() => $_has(6);
  @$pb.TagNumber(7)
  void clearCreateCwd() => $_clearField(7);

  /// Artifact ids to put in the session's folder and mention in the prompt.
  @$pb.TagNumber(8)
  $pb.PbList<$core.String> get attachments => $_getList(7);

  /// A hub session: run on the hub's machine in a fresh scratch folder.
  /// node and cwd may be left empty.
  @$pb.TagNumber(9)
  $core.bool get scratch => $_getBF(8);
  @$pb.TagNumber(9)
  set scratch($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasScratch() => $_has(8);
  @$pb.TagNumber(9)
  void clearScratch() => $_clearField(9);

  /// Core profile id, resolved by the hub before the command reaches an agent.
  @$pb.TagNumber(10)
  $core.String get profile => $_getSZ(9);
  @$pb.TagNumber(10)
  set profile($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasProfile() => $_has(9);
  @$pb.TagNumber(10)
  void clearProfile() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get taskRole => $_getSZ(10);
  @$pb.TagNumber(11)
  set taskRole($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasTaskRole() => $_has(10);
  @$pb.TagNumber(11)
  void clearTaskRole() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get parentTask => $_getSZ(11);
  @$pb.TagNumber(12)
  set parentTask($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasParentTask() => $_has(11);
  @$pb.TagNumber(12)
  void clearParentTask() => $_clearField(12);

  /// What the task needs from a model: long_context, review, test, etc.
  @$pb.TagNumber(13)
  $core.String get capability => $_getSZ(12);
  @$pb.TagNumber(13)
  set capability($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasCapability() => $_has(12);
  @$pb.TagNumber(13)
  void clearCapability() => $_clearField(13);
}

/// REST body for POST /api/v1/sessions/{id}/archive.
class ArchiveSession extends $pb.GeneratedMessage {
  factory ArchiveSession({
    $core.bool? archived,
  }) {
    final result = ArchiveSession._();
    if (archived != null) result.archived = archived;
    return result;
  }

  ArchiveSession._();

  factory ArchiveSession.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArchiveSession()..mergeFromBuffer(data, registry);
  factory ArchiveSession.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArchiveSession()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArchiveSession',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: ArchiveSession.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'archived')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArchiveSession clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArchiveSession copyWith(void Function(ArchiveSession) updates) =>
      super.copyWith((message) => updates(message as ArchiveSession))
          as ArchiveSession;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ArchiveSession() / ArchiveSession.new instead')
  static ArchiveSession create() => ArchiveSession._();
  static $pb.GeneratedMessage $_createMessage() => ArchiveSession._();
  @$core.override
  ArchiveSession createEmptyInstance() => ArchiveSession._();
  @$core.pragma('dart2js:noInline')
  static ArchiveSession getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ArchiveSession>(
          ArchiveSession.$_createMessage);
  static ArchiveSession? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get archived => $_getBF(0);
  @$pb.TagNumber(1)
  set archived($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasArchived() => $_has(0);
  @$pb.TagNumber(1)
  void clearArchived() => $_clearField(1);
}

/// REST body for POST /api/v1/sessions/{id}/global.
class SetGlobal extends $pb.GeneratedMessage {
  factory SetGlobal({
    $core.bool? global,
  }) {
    final result = SetGlobal._();
    if (global != null) result.global = global;
    return result;
  }

  SetGlobal._();

  factory SetGlobal.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetGlobal()..mergeFromBuffer(data, registry);
  factory SetGlobal.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetGlobal()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetGlobal',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: SetGlobal.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'global')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetGlobal clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetGlobal copyWith(void Function(SetGlobal) updates) =>
      super.copyWith((message) => updates(message as SetGlobal)) as SetGlobal;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SetGlobal() / SetGlobal.new instead')
  static SetGlobal create() => SetGlobal._();
  static $pb.GeneratedMessage $_createMessage() => SetGlobal._();
  @$core.override
  SetGlobal createEmptyInstance() => SetGlobal._();
  @$core.pragma('dart2js:noInline')
  static SetGlobal getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetGlobal>(SetGlobal.$_createMessage);
  static SetGlobal? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get global => $_getBF(0);
  @$pb.TagNumber(1)
  set global($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasGlobal() => $_has(0);
  @$pb.TagNumber(1)
  void clearGlobal() => $_clearField(1);
}

class SendMessage extends $pb.GeneratedMessage {
  factory SendMessage({
    $core.String? session,
    $core.String? text,
    $core.bool? fork,
    $core.Iterable<$core.String>? attachments,
    $core.String? clientId,
  }) {
    final result = SendMessage._();
    if (session != null) result.session = session;
    if (text != null) result.text = text;
    if (fork != null) result.fork = fork;
    if (attachments != null) result.attachments.addAll(attachments);
    if (clientId != null) result.clientId = clientId;
    return result;
  }

  SendMessage._();

  factory SendMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SendMessage()..mergeFromBuffer(data, registry);
  factory SendMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SendMessage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SendMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: SendMessage.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..aOS(2, _omitFieldNames ? '' : 'text')
    ..aOB(3, _omitFieldNames ? '' : 'fork')
    ..pPS(4, _omitFieldNames ? '' : 'attachments')
    ..aOS(5, _omitFieldNames ? '' : 'clientId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendMessage copyWith(void Function(SendMessage) updates) =>
      super.copyWith((message) => updates(message as SendMessage))
          as SendMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SendMessage() / SendMessage.new instead')
  static SendMessage create() => SendMessage._();
  static $pb.GeneratedMessage $_createMessage() => SendMessage._();
  @$core.override
  SendMessage createEmptyInstance() => SendMessage._();
  @$core.pragma('dart2js:noInline')
  static SendMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SendMessage>(
          SendMessage.$_createMessage);
  static SendMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get text => $_getSZ(1);
  @$pb.TagNumber(2)
  set text($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasText() => $_has(1);
  @$pb.TagNumber(2)
  void clearText() => $_clearField(2);

  /// Continue in a new session id, leaving the original untouched.
  @$pb.TagNumber(3)
  $core.bool get fork => $_getBF(2);
  @$pb.TagNumber(3)
  set fork($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFork() => $_has(2);
  @$pb.TagNumber(3)
  void clearFork() => $_clearField(3);

  /// Artifact ids to put in the session's folder and mention in the message.
  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get attachments => $_getList(3);

  /// Made by the client, once per message: the hub sends a repeat only once,
  /// and stamps it on the user item the message becomes.
  @$pb.TagNumber(5)
  $core.String get clientId => $_getSZ(4);
  @$pb.TagNumber(5)
  set clientId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasClientId() => $_has(4);
  @$pb.TagNumber(5)
  void clearClientId() => $_clearField(5);
}

/// Stops the current turn; the session stays open.
class InterruptSession extends $pb.GeneratedMessage {
  factory InterruptSession({
    $core.String? session,
  }) {
    final result = InterruptSession._();
    if (session != null) result.session = session;
    return result;
  }

  InterruptSession._();

  factory InterruptSession.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InterruptSession()..mergeFromBuffer(data, registry);
  factory InterruptSession.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      InterruptSession()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InterruptSession',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: InterruptSession.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InterruptSession clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InterruptSession copyWith(void Function(InterruptSession) updates) =>
      super.copyWith((message) => updates(message as InterruptSession))
          as InterruptSession;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use InterruptSession() / InterruptSession.new instead')
  static InterruptSession create() => InterruptSession._();
  static $pb.GeneratedMessage $_createMessage() => InterruptSession._();
  @$core.override
  InterruptSession createEmptyInstance() => InterruptSession._();
  @$core.pragma('dart2js:noInline')
  static InterruptSession getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<InterruptSession>(
          InterruptSession.$_createMessage);
  static InterruptSession? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);
}

/// Ends a session the agent hosts (tmux or headless). Sessions open in your
/// own terminal can only be interrupted, not ended.
class StopSession extends $pb.GeneratedMessage {
  factory StopSession({
    $core.String? session,
  }) {
    final result = StopSession._();
    if (session != null) result.session = session;
    return result;
  }

  StopSession._();

  factory StopSession.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StopSession()..mergeFromBuffer(data, registry);
  factory StopSession.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      StopSession()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'StopSession',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: StopSession.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StopSession clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  StopSession copyWith(void Function(StopSession) updates) =>
      super.copyWith((message) => updates(message as StopSession))
          as StopSession;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use StopSession() / StopSession.new instead')
  static StopSession create() => StopSession._();
  static $pb.GeneratedMessage $_createMessage() => StopSession._();
  @$core.override
  StopSession createEmptyInstance() => StopSession._();
  @$core.pragma('dart2js:noInline')
  static StopSession getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<StopSession>(
          StopSession.$_createMessage);
  static StopSession? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);
}

class Welcome extends $pb.GeneratedMessage {
  factory Welcome({
    $core.String? hubVersion,
    $core.Iterable<NodeStatus>? nodes,
    $core.Iterable<SessionInfo>? sessions,
    $core.Iterable<ApprovalRequest>? pendingApprovals,
    Preferences? preferences,
    $core.String? hubNode,
    $core.String? deviceId,
    $core.String? clientIp,
    $core.Iterable<Chat>? chats,
    UpdateManifest? update,
    $core.String? notifyUrl,
    User? me,
    $core.Iterable<User>? users,
    AgentProfileList? profiles,
    TokenStatus? tokenStatus,
  }) {
    final result = Welcome._();
    if (hubVersion != null) result.hubVersion = hubVersion;
    if (nodes != null) result.nodes.addAll(nodes);
    if (sessions != null) result.sessions.addAll(sessions);
    if (pendingApprovals != null)
      result.pendingApprovals.addAll(pendingApprovals);
    if (preferences != null) result.preferences = preferences;
    if (hubNode != null) result.hubNode = hubNode;
    if (deviceId != null) result.deviceId = deviceId;
    if (clientIp != null) result.clientIp = clientIp;
    if (chats != null) result.chats.addAll(chats);
    if (update != null) result.update = update;
    if (notifyUrl != null) result.notifyUrl = notifyUrl;
    if (me != null) result.me = me;
    if (users != null) result.users.addAll(users);
    if (profiles != null) result.profiles = profiles;
    if (tokenStatus != null) result.tokenStatus = tokenStatus;
    return result;
  }

  Welcome._();

  factory Welcome.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Welcome()..mergeFromBuffer(data, registry);
  factory Welcome.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Welcome()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Welcome',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: Welcome.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'hubVersion')
    ..pPM<NodeStatus>(2, _omitFieldNames ? '' : 'nodes',
        subBuilder: NodeStatus.$_createMessage)
    ..pPM<SessionInfo>(3, _omitFieldNames ? '' : 'sessions',
        subBuilder: SessionInfo.$_createMessage)
    ..pPM<ApprovalRequest>(4, _omitFieldNames ? '' : 'pendingApprovals',
        subBuilder: ApprovalRequest.$_createMessage)
    ..aOM<Preferences>(5, _omitFieldNames ? '' : 'preferences',
        subBuilder: Preferences.$_createMessage)
    ..aOS(6, _omitFieldNames ? '' : 'hubNode')
    ..aOS(7, _omitFieldNames ? '' : 'deviceId')
    ..aOS(8, _omitFieldNames ? '' : 'clientIp')
    ..pPM<Chat>(9, _omitFieldNames ? '' : 'chats',
        subBuilder: Chat.$_createMessage)
    ..aOM<UpdateManifest>(10, _omitFieldNames ? '' : 'update',
        subBuilder: UpdateManifest.$_createMessage)
    ..aOS(11, _omitFieldNames ? '' : 'notifyUrl')
    ..aOM<User>(12, _omitFieldNames ? '' : 'me',
        subBuilder: User.$_createMessage)
    ..pPM<User>(13, _omitFieldNames ? '' : 'users',
        subBuilder: User.$_createMessage)
    ..aOM<AgentProfileList>(14, _omitFieldNames ? '' : 'profiles',
        subBuilder: AgentProfileList.$_createMessage)
    ..aOM<TokenStatus>(15, _omitFieldNames ? '' : 'tokenStatus',
        subBuilder: TokenStatus.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Welcome clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Welcome copyWith(void Function(Welcome) updates) =>
      super.copyWith((message) => updates(message as Welcome)) as Welcome;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Welcome() / Welcome.new instead')
  static Welcome create() => Welcome._();
  static $pb.GeneratedMessage $_createMessage() => Welcome._();
  @$core.override
  Welcome createEmptyInstance() => Welcome._();
  @$core.pragma('dart2js:noInline')
  static Welcome getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Welcome>(Welcome.$_createMessage);
  static Welcome? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get hubVersion => $_getSZ(0);
  @$pb.TagNumber(1)
  set hubVersion($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasHubVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearHubVersion() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<NodeStatus> get nodes => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<SessionInfo> get sessions => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<ApprovalRequest> get pendingApprovals => $_getList(3);

  /// Unset until some client has saved them.
  @$pb.TagNumber(5)
  Preferences get preferences => $_getN(4);
  @$pb.TagNumber(5)
  set preferences(Preferences value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasPreferences() => $_has(4);
  @$pb.TagNumber(5)
  void clearPreferences() => $_clearField(5);
  @$pb.TagNumber(5)
  Preferences ensurePreferences() => $_ensure(4);

  /// The node running on the hub's own machine, where hub sessions run.
  @$pb.TagNumber(6)
  $core.String get hubNode => $_getSZ(5);
  @$pb.TagNumber(6)
  set hubNode($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasHubNode() => $_has(5);
  @$pb.TagNumber(6)
  void clearHubNode() => $_clearField(6);

  /// About the client receiving this: its paired device id (empty for the
  /// admin token or a trusted tailnet) and the address it connected from,
  /// which matches NodeStatus.ip for the node on its own machine.
  @$pb.TagNumber(7)
  $core.String get deviceId => $_getSZ(6);
  @$pb.TagNumber(7)
  set deviceId($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDeviceId() => $_has(6);
  @$pb.TagNumber(7)
  void clearDeviceId() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get clientIp => $_getSZ(7);
  @$pb.TagNumber(8)
  set clientIp($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasClientIp() => $_has(7);
  @$pb.TagNumber(8)
  void clearClientIp() => $_clearField(8);

  /// Conversations, newest first; empty from a hub before 0.16.
  @$pb.TagNumber(9)
  $pb.PbList<Chat> get chats => $_getList(8);

  /// The newest release the hub knows of; unset when it knows none.
  @$pb.TagNumber(10)
  UpdateManifest get update => $_getN(9);
  @$pb.TagNumber(10)
  set update(UpdateManifest value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasUpdate() => $_has(9);
  @$pb.TagNumber(10)
  void clearUpdate() => $_clearField(10);
  @$pb.TagNumber(10)
  UpdateManifest ensureUpdate() => $_ensure(9);

  /// The public address that serves only notifications (a Cloudflare tunnel);
  /// empty when the hub has none. Changes are sent as NotifyEndpoint.
  @$pb.TagNumber(11)
  $core.String get notifyUrl => $_getSZ(10);
  @$pb.TagNumber(11)
  set notifyUrl($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasNotifyUrl() => $_has(10);
  @$pb.TagNumber(11)
  void clearNotifyUrl() => $_clearField(11);

  /// The user this connection belongs to, and everyone on the hub (names
  /// only, for showing who owns what).
  @$pb.TagNumber(12)
  User get me => $_getN(11);
  @$pb.TagNumber(12)
  set me(User value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasMe() => $_has(11);
  @$pb.TagNumber(12)
  void clearMe() => $_clearField(12);
  @$pb.TagNumber(12)
  User ensureMe() => $_ensure(11);

  @$pb.TagNumber(13)
  $pb.PbList<User> get users => $_getList(12);

  /// Core-owned engine choices and token routing, for clients that have no
  /// separate setup step (Herdr, tetherctl and the optional apps).
  @$pb.TagNumber(14)
  AgentProfileList get profiles => $_getN(13);
  @$pb.TagNumber(14)
  set profiles(AgentProfileList value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasProfiles() => $_has(13);
  @$pb.TagNumber(14)
  void clearProfiles() => $_clearField(14);
  @$pb.TagNumber(14)
  AgentProfileList ensureProfiles() => $_ensure(13);

  @$pb.TagNumber(15)
  TokenStatus get tokenStatus => $_getN(14);
  @$pb.TagNumber(15)
  set tokenStatus(TokenStatus value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasTokenStatus() => $_has(14);
  @$pb.TagNumber(15)
  void clearTokenStatus() => $_clearField(15);
  @$pb.TagNumber(15)
  TokenStatus ensureTokenStatus() => $_ensure(14);
}

/// A person using the hub. The hub's owner is the first user and an admin.
class User extends $pb.GeneratedMessage {
  factory User({
    $core.String? id,
    $core.String? name,
    $core.String? role,
    $fixnum.Int64? createdMs,
  }) {
    final result = User._();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (role != null) result.role = role;
    if (createdMs != null) result.createdMs = createdMs;
    return result;
  }

  User._();

  factory User.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      User()..mergeFromBuffer(data, registry);
  factory User.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      User()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'User',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: User.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'role')
    ..aInt64(4, _omitFieldNames ? '' : 'createdMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  User clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  User copyWith(void Function(User) updates) =>
      super.copyWith((message) => updates(message as User)) as User;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use User() / User.new instead')
  static User create() => User._();
  static $pb.GeneratedMessage $_createMessage() => User._();
  @$core.override
  User createEmptyInstance() => User._();
  @$core.pragma('dart2js:noInline')
  static User getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<User>(User.$_createMessage);
  static User? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  /// "admin" or "member".
  @$pb.TagNumber(3)
  $core.String get role => $_getSZ(2);
  @$pb.TagNumber(3)
  set role($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRole() => $_has(2);
  @$pb.TagNumber(3)
  void clearRole() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get createdMs => $_getI64(3);
  @$pb.TagNumber(4)
  set createdMs($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCreatedMs() => $_has(3);
  @$pb.TagNumber(4)
  void clearCreatedMs() => $_clearField(4);
}

class UserList extends $pb.GeneratedMessage {
  factory UserList({
    $core.Iterable<User>? users,
  }) {
    final result = UserList._();
    if (users != null) result.users.addAll(users);
    return result;
  }

  UserList._();

  factory UserList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UserList()..mergeFromBuffer(data, registry);
  factory UserList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UserList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UserList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: UserList.$_createMessage)
    ..pPM<User>(1, _omitFieldNames ? '' : 'users',
        subBuilder: User.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UserList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UserList copyWith(void Function(UserList) updates) =>
      super.copyWith((message) => updates(message as UserList)) as UserList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UserList() / UserList.new instead')
  static UserList create() => UserList._();
  static $pb.GeneratedMessage $_createMessage() => UserList._();
  @$core.override
  UserList createEmptyInstance() => UserList._();
  @$core.pragma('dart2js:noInline')
  static UserList getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UserList>(UserList.$_createMessage);
  static UserList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<User> get users => $_getList(0);
}

/// A teammate's use of a device: "full" (Claude sessions and jobs, run under
/// the device owner's Claude login) or "jobs" (plain processes only).
class DeviceGrant extends $pb.GeneratedMessage {
  factory DeviceGrant({
    $core.String? user,
    $core.String? access,
    $fixnum.Int64? grantedMs,
    $core.int? startHour,
    $core.int? endHour,
    $core.String? days,
    $core.String? timezone,
  }) {
    final result = DeviceGrant._();
    if (user != null) result.user = user;
    if (access != null) result.access = access;
    if (grantedMs != null) result.grantedMs = grantedMs;
    if (startHour != null) result.startHour = startHour;
    if (endHour != null) result.endHour = endHour;
    if (days != null) result.days = days;
    if (timezone != null) result.timezone = timezone;
    return result;
  }

  DeviceGrant._();

  factory DeviceGrant.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceGrant()..mergeFromBuffer(data, registry);
  factory DeviceGrant.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceGrant()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceGrant',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: DeviceGrant.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'user')
    ..aOS(2, _omitFieldNames ? '' : 'access')
    ..aInt64(3, _omitFieldNames ? '' : 'grantedMs')
    ..aI(4, _omitFieldNames ? '' : 'startHour')
    ..aI(5, _omitFieldNames ? '' : 'endHour')
    ..aOS(6, _omitFieldNames ? '' : 'days')
    ..aOS(7, _omitFieldNames ? '' : 'timezone')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceGrant clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceGrant copyWith(void Function(DeviceGrant) updates) =>
      super.copyWith((message) => updates(message as DeviceGrant))
          as DeviceGrant;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DeviceGrant() / DeviceGrant.new instead')
  static DeviceGrant create() => DeviceGrant._();
  static $pb.GeneratedMessage $_createMessage() => DeviceGrant._();
  @$core.override
  DeviceGrant createEmptyInstance() => DeviceGrant._();
  @$core.pragma('dart2js:noInline')
  static DeviceGrant getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DeviceGrant>(
          DeviceGrant.$_createMessage);
  static DeviceGrant? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get user => $_getSZ(0);
  @$pb.TagNumber(1)
  set user($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUser() => $_has(0);
  @$pb.TagNumber(1)
  void clearUser() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get access => $_getSZ(1);
  @$pb.TagNumber(2)
  set access($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAccess() => $_has(1);
  @$pb.TagNumber(2)
  void clearAccess() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get grantedMs => $_getI64(2);
  @$pb.TagNumber(3)
  set grantedMs($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasGrantedMs() => $_has(2);
  @$pb.TagNumber(3)
  void clearGrantedMs() => $_clearField(3);

  /// Allowed daily time window (0-23 hours). If start_hour == end_hour (e.g. 0 and 0),
  /// access is unrestricted 24/7. When start_hour > end_hour (e.g. 20 to 10),
  /// the window spans overnight (from 20:00 to 10:00 next day).
  @$pb.TagNumber(4)
  $core.int get startHour => $_getIZ(3);
  @$pb.TagNumber(4)
  set startHour($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasStartHour() => $_has(3);
  @$pb.TagNumber(4)
  void clearStartHour() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get endHour => $_getIZ(4);
  @$pb.TagNumber(5)
  set endHour($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEndHour() => $_has(4);
  @$pb.TagNumber(5)
  void clearEndHour() => $_clearField(5);

  /// Comma-separated days of week, e.g. "mon,tue,wed,thu,fri,sat,sun". Empty means all.
  @$pb.TagNumber(6)
  $core.String get days => $_getSZ(5);
  @$pb.TagNumber(6)
  set days($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDays() => $_has(5);
  @$pb.TagNumber(6)
  void clearDays() => $_clearField(6);

  /// IANA timezone e.g. "America/New_York" or "Local". Empty means local node timezone.
  @$pb.TagNumber(7)
  $core.String get timezone => $_getSZ(6);
  @$pb.TagNumber(7)
  set timezone($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasTimezone() => $_has(6);
  @$pb.TagNumber(7)
  void clearTimezone() => $_clearField(7);
}

/// A reserved time block on a node, giving the user priority/permission to run
/// jobs and sessions during that period.
class DeviceSlot extends $pb.GeneratedMessage {
  factory DeviceSlot({
    $core.String? id,
    $core.String? node,
    $core.String? user,
    $fixnum.Int64? startMs,
    $fixnum.Int64? endMs,
    $core.String? notes,
    $fixnum.Int64? createdMs,
  }) {
    final result = DeviceSlot._();
    if (id != null) result.id = id;
    if (node != null) result.node = node;
    if (user != null) result.user = user;
    if (startMs != null) result.startMs = startMs;
    if (endMs != null) result.endMs = endMs;
    if (notes != null) result.notes = notes;
    if (createdMs != null) result.createdMs = createdMs;
    return result;
  }

  DeviceSlot._();

  factory DeviceSlot.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceSlot()..mergeFromBuffer(data, registry);
  factory DeviceSlot.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceSlot()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceSlot',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: DeviceSlot.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'node')
    ..aOS(3, _omitFieldNames ? '' : 'user')
    ..aInt64(4, _omitFieldNames ? '' : 'startMs')
    ..aInt64(5, _omitFieldNames ? '' : 'endMs')
    ..aOS(6, _omitFieldNames ? '' : 'notes')
    ..aInt64(7, _omitFieldNames ? '' : 'createdMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceSlot clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceSlot copyWith(void Function(DeviceSlot) updates) =>
      super.copyWith((message) => updates(message as DeviceSlot)) as DeviceSlot;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DeviceSlot() / DeviceSlot.new instead')
  static DeviceSlot create() => DeviceSlot._();
  static $pb.GeneratedMessage $_createMessage() => DeviceSlot._();
  @$core.override
  DeviceSlot createEmptyInstance() => DeviceSlot._();
  @$core.pragma('dart2js:noInline')
  static DeviceSlot getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeviceSlot>(DeviceSlot.$_createMessage);
  static DeviceSlot? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get node => $_getSZ(1);
  @$pb.TagNumber(2)
  set node($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNode() => $_has(1);
  @$pb.TagNumber(2)
  void clearNode() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get user => $_getSZ(2);
  @$pb.TagNumber(3)
  set user($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUser() => $_has(2);
  @$pb.TagNumber(3)
  void clearUser() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get startMs => $_getI64(3);
  @$pb.TagNumber(4)
  set startMs($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasStartMs() => $_has(3);
  @$pb.TagNumber(4)
  void clearStartMs() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get endMs => $_getI64(4);
  @$pb.TagNumber(5)
  set endMs($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEndMs() => $_has(4);
  @$pb.TagNumber(5)
  void clearEndMs() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get notes => $_getSZ(5);
  @$pb.TagNumber(6)
  set notes($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasNotes() => $_has(5);
  @$pb.TagNumber(6)
  void clearNotes() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get createdMs => $_getI64(6);
  @$pb.TagNumber(7)
  set createdMs($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasCreatedMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearCreatedMs() => $_clearField(7);
}

class DeviceSlotList extends $pb.GeneratedMessage {
  factory DeviceSlotList({
    $core.Iterable<DeviceSlot>? slots,
  }) {
    final result = DeviceSlotList._();
    if (slots != null) result.slots.addAll(slots);
    return result;
  }

  DeviceSlotList._();

  factory DeviceSlotList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceSlotList()..mergeFromBuffer(data, registry);
  factory DeviceSlotList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceSlotList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceSlotList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: DeviceSlotList.$_createMessage)
    ..pPM<DeviceSlot>(1, _omitFieldNames ? '' : 'slots',
        subBuilder: DeviceSlot.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceSlotList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceSlotList copyWith(void Function(DeviceSlotList) updates) =>
      super.copyWith((message) => updates(message as DeviceSlotList))
          as DeviceSlotList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DeviceSlotList() / DeviceSlotList.new instead')
  static DeviceSlotList create() => DeviceSlotList._();
  static $pb.GeneratedMessage $_createMessage() => DeviceSlotList._();
  @$core.override
  DeviceSlotList createEmptyInstance() => DeviceSlotList._();
  @$core.pragma('dart2js:noInline')
  static DeviceSlotList getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<DeviceSlotList>(
          DeviceSlotList.$_createMessage);
  static DeviceSlotList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<DeviceSlot> get slots => $_getList(0);
}

class BookSlotRequest extends $pb.GeneratedMessage {
  factory BookSlotRequest({
    $core.String? user,
    $fixnum.Int64? startMs,
    $fixnum.Int64? endMs,
    $core.String? notes,
  }) {
    final result = BookSlotRequest._();
    if (user != null) result.user = user;
    if (startMs != null) result.startMs = startMs;
    if (endMs != null) result.endMs = endMs;
    if (notes != null) result.notes = notes;
    return result;
  }

  BookSlotRequest._();

  factory BookSlotRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BookSlotRequest()..mergeFromBuffer(data, registry);
  factory BookSlotRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BookSlotRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BookSlotRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: BookSlotRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'user')
    ..aInt64(2, _omitFieldNames ? '' : 'startMs')
    ..aInt64(3, _omitFieldNames ? '' : 'endMs')
    ..aOS(4, _omitFieldNames ? '' : 'notes')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BookSlotRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BookSlotRequest copyWith(void Function(BookSlotRequest) updates) =>
      super.copyWith((message) => updates(message as BookSlotRequest))
          as BookSlotRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BookSlotRequest() / BookSlotRequest.new instead')
  static BookSlotRequest create() => BookSlotRequest._();
  static $pb.GeneratedMessage $_createMessage() => BookSlotRequest._();
  @$core.override
  BookSlotRequest createEmptyInstance() => BookSlotRequest._();
  @$core.pragma('dart2js:noInline')
  static BookSlotRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<BookSlotRequest>(
          BookSlotRequest.$_createMessage);
  static BookSlotRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get user => $_getSZ(0);
  @$pb.TagNumber(1)
  set user($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUser() => $_has(0);
  @$pb.TagNumber(1)
  void clearUser() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get startMs => $_getI64(1);
  @$pb.TagNumber(2)
  set startMs($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasStartMs() => $_has(1);
  @$pb.TagNumber(2)
  void clearStartMs() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get endMs => $_getI64(2);
  @$pb.TagNumber(3)
  set endMs($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasEndMs() => $_has(2);
  @$pb.TagNumber(3)
  void clearEndMs() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get notes => $_getSZ(3);
  @$pb.TagNumber(4)
  set notes($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasNotes() => $_has(3);
  @$pb.TagNumber(4)
  void clearNotes() => $_clearField(4);
}

/// Who sees a chat besides its owner: "read" or "collaborate".
class ChatShare extends $pb.GeneratedMessage {
  factory ChatShare({
    $core.String? user,
    $core.String? access,
  }) {
    final result = ChatShare._();
    if (user != null) result.user = user;
    if (access != null) result.access = access;
    return result;
  }

  ChatShare._();

  factory ChatShare.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChatShare()..mergeFromBuffer(data, registry);
  factory ChatShare.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChatShare()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ChatShare',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: ChatShare.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'user')
    ..aOS(2, _omitFieldNames ? '' : 'access')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChatShare clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChatShare copyWith(void Function(ChatShare) updates) =>
      super.copyWith((message) => updates(message as ChatShare)) as ChatShare;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ChatShare() / ChatShare.new instead')
  static ChatShare create() => ChatShare._();
  static $pb.GeneratedMessage $_createMessage() => ChatShare._();
  @$core.override
  ChatShare createEmptyInstance() => ChatShare._();
  @$core.pragma('dart2js:noInline')
  static ChatShare getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ChatShare>(ChatShare.$_createMessage);
  static ChatShare? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get user => $_getSZ(0);
  @$pb.TagNumber(1)
  set user($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUser() => $_has(0);
  @$pb.TagNumber(1)
  void clearUser() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get access => $_getSZ(1);
  @$pb.TagNumber(2)
  set access($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAccess() => $_has(1);
  @$pb.TagNumber(2)
  void clearAccess() => $_clearField(2);
}

/// Where notifications can be fetched without Tailscale.
class NotifyEndpoint extends $pb.GeneratedMessage {
  factory NotifyEndpoint({
    $core.String? url,
  }) {
    final result = NotifyEndpoint._();
    if (url != null) result.url = url;
    return result;
  }

  NotifyEndpoint._();

  factory NotifyEndpoint.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NotifyEndpoint()..mergeFromBuffer(data, registry);
  factory NotifyEndpoint.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NotifyEndpoint()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NotifyEndpoint',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: NotifyEndpoint.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'url')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyEndpoint clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NotifyEndpoint copyWith(void Function(NotifyEndpoint) updates) =>
      super.copyWith((message) => updates(message as NotifyEndpoint))
          as NotifyEndpoint;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use NotifyEndpoint() / NotifyEndpoint.new instead')
  static NotifyEndpoint create() => NotifyEndpoint._();
  static $pb.GeneratedMessage $_createMessage() => NotifyEndpoint._();
  @$core.override
  NotifyEndpoint createEmptyInstance() => NotifyEndpoint._();
  @$core.pragma('dart2js:noInline')
  static NotifyEndpoint getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<NotifyEndpoint>(
          NotifyEndpoint.$_createMessage);
  static NotifyEndpoint? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get url => $_getSZ(0);
  @$pb.TagNumber(1)
  set url($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUrl() => $_has(0);
  @$pb.TagNumber(1)
  void clearUrl() => $_clearField(1);
}

class Ack extends $pb.GeneratedMessage {
  factory Ack({
    $core.String? session,
  }) {
    final result = Ack._();
    if (session != null) result.session = session;
    return result;
  }

  Ack._();

  factory Ack.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Ack()..mergeFromBuffer(data, registry);
  factory Ack.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Ack()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Ack',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: Ack.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Ack clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Ack copyWith(void Function(Ack) updates) =>
      super.copyWith((message) => updates(message as Ack)) as Ack;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Ack() / Ack.new instead')
  static Ack create() => Ack._();
  static $pb.GeneratedMessage $_createMessage() => Ack._();
  @$core.override
  Ack createEmptyInstance() => Ack._();
  @$core.pragma('dart2js:noInline')
  static Ack getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Ack>(Ack.$_createMessage);
  static Ack? _defaultInstance;

  /// Set when the command created a session (create, or send with fork).
  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);
}

class Error extends $pb.GeneratedMessage {
  factory Error({
    $core.String? code,
    $core.String? message,
  }) {
    final result = Error._();
    if (code != null) result.code = code;
    if (message != null) result.message = message;
    return result;
  }

  Error._();

  factory Error.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Error()..mergeFromBuffer(data, registry);
  factory Error.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Error()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Error',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: Error.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'code')
    ..aOS(2, _omitFieldNames ? '' : 'message')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Error clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Error copyWith(void Function(Error) updates) =>
      super.copyWith((message) => updates(message as Error)) as Error;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Error() / Error.new instead')
  static Error create() => Error._();
  static $pb.GeneratedMessage $_createMessage() => Error._();
  @$core.override
  Error createEmptyInstance() => Error._();
  @$core.pragma('dart2js:noInline')
  static Error getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Error>(Error.$_createMessage);
  static Error? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get code => $_getSZ(0);
  @$pb.TagNumber(1)
  set code($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearCode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get message => $_getSZ(1);
  @$pb.TagNumber(2)
  set message($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMessage() => $_has(1);
  @$pb.TagNumber(2)
  void clearMessage() => $_clearField(2);
}

class AgentHello extends $pb.GeneratedMessage {
  factory AgentHello({
    $core.String? token,
    NodeStatus? status,
  }) {
    final result = AgentHello._();
    if (token != null) result.token = token;
    if (status != null) result.status = status;
    return result;
  }

  AgentHello._();

  factory AgentHello.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentHello()..mergeFromBuffer(data, registry);
  factory AgentHello.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentHello()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgentHello',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: AgentHello.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'token')
    ..aOM<NodeStatus>(2, _omitFieldNames ? '' : 'status',
        subBuilder: NodeStatus.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentHello clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentHello copyWith(void Function(AgentHello) updates) =>
      super.copyWith((message) => updates(message as AgentHello)) as AgentHello;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AgentHello() / AgentHello.new instead')
  static AgentHello create() => AgentHello._();
  static $pb.GeneratedMessage $_createMessage() => AgentHello._();
  @$core.override
  AgentHello createEmptyInstance() => AgentHello._();
  @$core.pragma('dart2js:noInline')
  static AgentHello getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AgentHello>(AgentHello.$_createMessage);
  static AgentHello? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get token => $_getSZ(0);
  @$pb.TagNumber(1)
  set token($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasToken() => $_has(0);
  @$pb.TagNumber(1)
  void clearToken() => $_clearField(1);

  @$pb.TagNumber(2)
  NodeStatus get status => $_getN(1);
  @$pb.TagNumber(2)
  set status(NodeStatus value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasStatus() => $_has(1);
  @$pb.TagNumber(2)
  void clearStatus() => $_clearField(2);
  @$pb.TagNumber(2)
  NodeStatus ensureStatus() => $_ensure(1);
}

class SessionIndex extends $pb.GeneratedMessage {
  factory SessionIndex({
    $core.bool? full,
    $core.Iterable<SessionInfo>? sessions,
    $core.Iterable<$core.String>? removed,
  }) {
    final result = SessionIndex._();
    if (full != null) result.full = full;
    if (sessions != null) result.sessions.addAll(sessions);
    if (removed != null) result.removed.addAll(removed);
    return result;
  }

  SessionIndex._();

  factory SessionIndex.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionIndex()..mergeFromBuffer(data, registry);
  factory SessionIndex.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionIndex()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionIndex',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: SessionIndex.$_createMessage)
    ..aOB(1, _omitFieldNames ? '' : 'full')
    ..pPM<SessionInfo>(2, _omitFieldNames ? '' : 'sessions',
        subBuilder: SessionInfo.$_createMessage)
    ..pPS(3, _omitFieldNames ? '' : 'removed')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionIndex clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionIndex copyWith(void Function(SessionIndex) updates) =>
      super.copyWith((message) => updates(message as SessionIndex))
          as SessionIndex;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SessionIndex() / SessionIndex.new instead')
  static SessionIndex create() => SessionIndex._();
  static $pb.GeneratedMessage $_createMessage() => SessionIndex._();
  @$core.override
  SessionIndex createEmptyInstance() => SessionIndex._();
  @$core.pragma('dart2js:noInline')
  static SessionIndex getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SessionIndex>(
          SessionIndex.$_createMessage);
  static SessionIndex? _defaultInstance;

  /// True when sessions is the node's complete list; the hub forgets the
  /// node's other sessions.
  @$pb.TagNumber(1)
  $core.bool get full => $_getBF(0);
  @$pb.TagNumber(1)
  set full($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFull() => $_has(0);
  @$pb.TagNumber(1)
  void clearFull() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<SessionInfo> get sessions => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get removed => $_getList(2);
}

class RawEvents extends $pb.GeneratedMessage {
  factory RawEvents({
    $core.String? session,
    RawEvents_Source? source,
    $core.Iterable<$core.String>? lines,
    $fixnum.Int64? endOffset,
  }) {
    final result = RawEvents._();
    if (session != null) result.session = session;
    if (source != null) result.source = source;
    if (lines != null) result.lines.addAll(lines);
    if (endOffset != null) result.endOffset = endOffset;
    return result;
  }

  RawEvents._();

  factory RawEvents.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RawEvents()..mergeFromBuffer(data, registry);
  factory RawEvents.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RawEvents()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RawEvents',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: RawEvents.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..aE<RawEvents_Source>(2, _omitFieldNames ? '' : 'source',
        enumValues: RawEvents_Source.values)
    ..pPS(3, _omitFieldNames ? '' : 'lines')
    ..aInt64(4, _omitFieldNames ? '' : 'endOffset')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RawEvents clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RawEvents copyWith(void Function(RawEvents) updates) =>
      super.copyWith((message) => updates(message as RawEvents)) as RawEvents;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RawEvents() / RawEvents.new instead')
  static RawEvents create() => RawEvents._();
  static $pb.GeneratedMessage $_createMessage() => RawEvents._();
  @$core.override
  RawEvents createEmptyInstance() => RawEvents._();
  @$core.pragma('dart2js:noInline')
  static RawEvents getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RawEvents>(RawEvents.$_createMessage);
  static RawEvents? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);

  @$pb.TagNumber(2)
  RawEvents_Source get source => $_getN(1);
  @$pb.TagNumber(2)
  set source(RawEvents_Source value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSource() => $_has(1);
  @$pb.TagNumber(2)
  void clearSource() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get lines => $_getList(2);

  /// For transcripts: byte offset just past the last line.
  @$pb.TagNumber(4)
  $fixnum.Int64 get endOffset => $_getI64(3);
  @$pb.TagNumber(4)
  set endOffset($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEndOffset() => $_has(3);
  @$pb.TagNumber(4)
  void clearEndOffset() => $_clearField(4);
}

/// Exec runs one or more short commands in cwd and captures their output,
/// without making a job. The agent kills a step that outlasts its timeout.
class AgentCommand_Exec extends $pb.GeneratedMessage {
  factory AgentCommand_Exec({
    $core.String? id,
    $core.String? cwd,
    $core.Iterable<$core.String>? steps,
    $core.bool? continueOnError,
    $core.int? timeoutSeconds,
    $core.String? stdin,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? env,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? secretEnv,
    $fixnum.Int64? maxBytes,
    $core.bool? pipefail,
  }) {
    final result = AgentCommand_Exec._();
    if (id != null) result.id = id;
    if (cwd != null) result.cwd = cwd;
    if (steps != null) result.steps.addAll(steps);
    if (continueOnError != null) result.continueOnError = continueOnError;
    if (timeoutSeconds != null) result.timeoutSeconds = timeoutSeconds;
    if (stdin != null) result.stdin = stdin;
    if (env != null) result.env.addEntries(env);
    if (secretEnv != null) result.secretEnv.addEntries(secretEnv);
    if (maxBytes != null) result.maxBytes = maxBytes;
    if (pipefail != null) result.pipefail = pipefail;
    return result;
  }

  AgentCommand_Exec._();

  factory AgentCommand_Exec.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_Exec()..mergeFromBuffer(data, registry);
  factory AgentCommand_Exec.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_Exec()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgentCommand.Exec',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: AgentCommand_Exec.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'cwd')
    ..pPS(3, _omitFieldNames ? '' : 'steps')
    ..aOB(4, _omitFieldNames ? '' : 'continueOnError')
    ..aI(5, _omitFieldNames ? '' : 'timeoutSeconds')
    ..aOS(6, _omitFieldNames ? '' : 'stdin')
    ..m<$core.String, $core.String>(7, _omitFieldNames ? '' : 'env',
        entryClassName: 'AgentCommand.Exec.EnvEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('tether.v1'))
    ..m<$core.String, $core.String>(8, _omitFieldNames ? '' : 'secretEnv',
        entryClassName: 'AgentCommand.Exec.SecretEnvEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('tether.v1'))
    ..aInt64(9, _omitFieldNames ? '' : 'maxBytes')
    ..aOB(10, _omitFieldNames ? '' : 'pipefail')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_Exec clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_Exec copyWith(void Function(AgentCommand_Exec) updates) =>
      super.copyWith((message) => updates(message as AgentCommand_Exec))
          as AgentCommand_Exec;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AgentCommand_Exec() / AgentCommand_Exec.new instead')
  static AgentCommand_Exec create() => AgentCommand_Exec._();
  static $pb.GeneratedMessage $_createMessage() => AgentCommand_Exec._();
  @$core.override
  AgentCommand_Exec createEmptyInstance() => AgentCommand_Exec._();
  @$core.pragma('dart2js:noInline')
  static AgentCommand_Exec getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AgentCommand_Exec>(
          AgentCommand_Exec.$_createMessage);
  static AgentCommand_Exec? _defaultInstance;

  /// Echoed in the ExecResult.
  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get cwd => $_getSZ(1);
  @$pb.TagNumber(2)
  set cwd($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCwd() => $_has(1);
  @$pb.TagNumber(2)
  void clearCwd() => $_clearField(2);

  /// Run in order, each in its own shell. One command is one step.
  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get steps => $_getList(2);

  /// Keep going after a step fails; by default the rest are skipped.
  @$pb.TagNumber(4)
  $core.bool get continueOnError => $_getBF(3);
  @$pb.TagNumber(4)
  set continueOnError($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasContinueOnError() => $_has(3);
  @$pb.TagNumber(4)
  void clearContinueOnError() => $_clearField(4);

  /// Whole-run limit; the agent kills what is still running when it passes.
  @$pb.TagNumber(5)
  $core.int get timeoutSeconds => $_getIZ(4);
  @$pb.TagNumber(5)
  set timeoutSeconds($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTimeoutSeconds() => $_has(4);
  @$pb.TagNumber(5)
  void clearTimeoutSeconds() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get stdin => $_getSZ(5);
  @$pb.TagNumber(6)
  set stdin($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasStdin() => $_has(5);
  @$pb.TagNumber(6)
  void clearStdin() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbMap<$core.String, $core.String> get env => $_getMap(6);

  /// Values for the hub-resolved secret references; never written to disk
  /// and redacted from the result by the hub.
  @$pb.TagNumber(8)
  $pb.PbMap<$core.String, $core.String> get secretEnv => $_getMap(7);

  /// Per-stream byte cap; what is over it is dropped and flagged.
  @$pb.TagNumber(9)
  $fixnum.Int64 get maxBytes => $_getI64(8);
  @$pb.TagNumber(9)
  set maxBytes($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasMaxBytes() => $_has(8);
  @$pb.TagNumber(9)
  void clearMaxBytes() => $_clearField(9);

  /// Fail a pipeline whose earlier stage failed (bash -o pipefail where a
  /// POSIX shell has it). Default on.
  @$pb.TagNumber(10)
  $core.bool get pipefail => $_getBF(9);
  @$pb.TagNumber(10)
  set pipefail($core.bool value) => $_setBool(9, value);
  @$pb.TagNumber(10)
  $core.bool hasPipefail() => $_has(9);
  @$pb.TagNumber(10)
  void clearPipefail() => $_clearField(10);
}

/// FileOp reads, writes or edits one file on the node.
class AgentCommand_FileOp extends $pb.GeneratedMessage {
  factory AgentCommand_FileOp({
    $core.String? id,
    $core.String? op,
    $core.String? path,
    $core.String? content,
    $core.String? oldString,
    $core.String? newString,
    $core.int? offset,
    $core.int? limit,
    $core.int? mode,
    $fixnum.Int64? maxBytes,
    $core.bool? replaceAll,
    $core.bool? append,
  }) {
    final result = AgentCommand_FileOp._();
    if (id != null) result.id = id;
    if (op != null) result.op = op;
    if (path != null) result.path = path;
    if (content != null) result.content = content;
    if (oldString != null) result.oldString = oldString;
    if (newString != null) result.newString = newString;
    if (offset != null) result.offset = offset;
    if (limit != null) result.limit = limit;
    if (mode != null) result.mode = mode;
    if (maxBytes != null) result.maxBytes = maxBytes;
    if (replaceAll != null) result.replaceAll = replaceAll;
    if (append != null) result.append = append;
    return result;
  }

  AgentCommand_FileOp._();

  factory AgentCommand_FileOp.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_FileOp()..mergeFromBuffer(data, registry);
  factory AgentCommand_FileOp.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_FileOp()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgentCommand.FileOp',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: AgentCommand_FileOp.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'op')
    ..aOS(3, _omitFieldNames ? '' : 'path')
    ..aOS(4, _omitFieldNames ? '' : 'content')
    ..aOS(5, _omitFieldNames ? '' : 'oldString')
    ..aOS(6, _omitFieldNames ? '' : 'newString')
    ..aI(7, _omitFieldNames ? '' : 'offset')
    ..aI(8, _omitFieldNames ? '' : 'limit')
    ..aI(9, _omitFieldNames ? '' : 'mode', fieldType: $pb.PbFieldType.OU3)
    ..aInt64(10, _omitFieldNames ? '' : 'maxBytes')
    ..aOB(11, _omitFieldNames ? '' : 'replaceAll')
    ..aOB(12, _omitFieldNames ? '' : 'append')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_FileOp clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_FileOp copyWith(void Function(AgentCommand_FileOp) updates) =>
      super.copyWith((message) => updates(message as AgentCommand_FileOp))
          as AgentCommand_FileOp;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use AgentCommand_FileOp() / AgentCommand_FileOp.new instead')
  static AgentCommand_FileOp create() => AgentCommand_FileOp._();
  static $pb.GeneratedMessage $_createMessage() => AgentCommand_FileOp._();
  @$core.override
  AgentCommand_FileOp createEmptyInstance() => AgentCommand_FileOp._();
  @$core.pragma('dart2js:noInline')
  static AgentCommand_FileOp getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AgentCommand_FileOp>(
          AgentCommand_FileOp.$_createMessage);
  static AgentCommand_FileOp? _defaultInstance;

  /// Echoed in the FileResult.
  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  /// read, write or edit.
  @$pb.TagNumber(2)
  $core.String get op => $_getSZ(1);
  @$pb.TagNumber(2)
  set op($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOp() => $_has(1);
  @$pb.TagNumber(2)
  void clearOp() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get path => $_getSZ(2);
  @$pb.TagNumber(3)
  set path($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPath() => $_has(2);
  @$pb.TagNumber(3)
  void clearPath() => $_clearField(3);

  /// write: the whole new content.
  @$pb.TagNumber(4)
  $core.String get content => $_getSZ(3);
  @$pb.TagNumber(4)
  set content($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasContent() => $_has(3);
  @$pb.TagNumber(4)
  void clearContent() => $_clearField(4);

  /// edit: the text to find, and what replaces it.
  @$pb.TagNumber(5)
  $core.String get oldString => $_getSZ(4);
  @$pb.TagNumber(5)
  set oldString($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasOldString() => $_has(4);
  @$pb.TagNumber(5)
  void clearOldString() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get newString => $_getSZ(5);
  @$pb.TagNumber(6)
  set newString($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasNewString() => $_has(5);
  @$pb.TagNumber(6)
  void clearNewString() => $_clearField(6);

  /// read: the first line (1-based) and how many lines.
  @$pb.TagNumber(7)
  $core.int get offset => $_getIZ(6);
  @$pb.TagNumber(7)
  set offset($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasOffset() => $_has(6);
  @$pb.TagNumber(7)
  void clearOffset() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get limit => $_getIZ(7);
  @$pb.TagNumber(8)
  set limit($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasLimit() => $_has(7);
  @$pb.TagNumber(8)
  void clearLimit() => $_clearField(8);

  /// write: the file's mode, 0 for 0644.
  @$pb.TagNumber(9)
  $core.int get mode => $_getIZ(8);
  @$pb.TagNumber(9)
  set mode($core.int value) => $_setUnsignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasMode() => $_has(8);
  @$pb.TagNumber(9)
  void clearMode() => $_clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get maxBytes => $_getI64(9);
  @$pb.TagNumber(10)
  set maxBytes($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasMaxBytes() => $_has(9);
  @$pb.TagNumber(10)
  void clearMaxBytes() => $_clearField(10);

  /// edit: replace every occurrence instead of refusing an ambiguous match.
  @$pb.TagNumber(11)
  $core.bool get replaceAll => $_getBF(10);
  @$pb.TagNumber(11)
  set replaceAll($core.bool value) => $_setBool(10, value);
  @$pb.TagNumber(11)
  $core.bool hasReplaceAll() => $_has(10);
  @$pb.TagNumber(11)
  void clearReplaceAll() => $_clearField(11);

  /// write: append instead of replacing the file.
  @$pb.TagNumber(12)
  $core.bool get append => $_getBF(11);
  @$pb.TagNumber(12)
  set append($core.bool value) => $_setBool(11, value);
  @$pb.TagNumber(12)
  $core.bool hasAppend() => $_has(11);
  @$pb.TagNumber(12)
  void clearAppend() => $_clearField(12);
}

/// JobLogQuery pages or filters a job's whole log file on the node, which
/// keeps far more than the tail the hub holds.
class AgentCommand_JobLogQuery extends $pb.GeneratedMessage {
  factory AgentCommand_JobLogQuery({
    $core.String? id,
    $core.String? job,
    $core.int? head,
    $core.int? tail,
    $core.int? offset,
    $core.int? limit,
    $core.String? match,
    $fixnum.Int64? sinceOffset,
    $fixnum.Int64? maxBytes,
  }) {
    final result = AgentCommand_JobLogQuery._();
    if (id != null) result.id = id;
    if (job != null) result.job = job;
    if (head != null) result.head = head;
    if (tail != null) result.tail = tail;
    if (offset != null) result.offset = offset;
    if (limit != null) result.limit = limit;
    if (match != null) result.match = match;
    if (sinceOffset != null) result.sinceOffset = sinceOffset;
    if (maxBytes != null) result.maxBytes = maxBytes;
    return result;
  }

  AgentCommand_JobLogQuery._();

  factory AgentCommand_JobLogQuery.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_JobLogQuery()..mergeFromBuffer(data, registry);
  factory AgentCommand_JobLogQuery.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_JobLogQuery()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgentCommand.JobLogQuery',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: AgentCommand_JobLogQuery.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'job')
    ..aI(3, _omitFieldNames ? '' : 'head')
    ..aI(4, _omitFieldNames ? '' : 'tail')
    ..aI(5, _omitFieldNames ? '' : 'offset')
    ..aI(6, _omitFieldNames ? '' : 'limit')
    ..aOS(7, _omitFieldNames ? '' : 'match')
    ..aInt64(8, _omitFieldNames ? '' : 'sinceOffset')
    ..aInt64(9, _omitFieldNames ? '' : 'maxBytes')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_JobLogQuery clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_JobLogQuery copyWith(
          void Function(AgentCommand_JobLogQuery) updates) =>
      super.copyWith((message) => updates(message as AgentCommand_JobLogQuery))
          as AgentCommand_JobLogQuery;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AgentCommand_JobLogQuery() / AgentCommand_JobLogQuery.new instead')
  static AgentCommand_JobLogQuery create() => AgentCommand_JobLogQuery._();
  static $pb.GeneratedMessage $_createMessage() => AgentCommand_JobLogQuery._();
  @$core.override
  AgentCommand_JobLogQuery createEmptyInstance() =>
      AgentCommand_JobLogQuery._();
  @$core.pragma('dart2js:noInline')
  static AgentCommand_JobLogQuery getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AgentCommand_JobLogQuery>(
          AgentCommand_JobLogQuery.$_createMessage);
  static AgentCommand_JobLogQuery? _defaultInstance;

  /// Echoed in the JobLogPage.
  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get job => $_getSZ(1);
  @$pb.TagNumber(2)
  set job($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasJob() => $_has(1);
  @$pb.TagNumber(2)
  void clearJob() => $_clearField(2);

  /// The first lines (head) or the last ones (tail); offset+limit pages
  /// from the start; since_offset continues from a byte offset.
  @$pb.TagNumber(3)
  $core.int get head => $_getIZ(2);
  @$pb.TagNumber(3)
  set head($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHead() => $_has(2);
  @$pb.TagNumber(3)
  void clearHead() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get tail => $_getIZ(3);
  @$pb.TagNumber(4)
  set tail($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTail() => $_has(3);
  @$pb.TagNumber(4)
  void clearTail() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get offset => $_getIZ(4);
  @$pb.TagNumber(5)
  set offset($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasOffset() => $_has(4);
  @$pb.TagNumber(5)
  void clearOffset() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get limit => $_getIZ(5);
  @$pb.TagNumber(6)
  set limit($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasLimit() => $_has(5);
  @$pb.TagNumber(6)
  void clearLimit() => $_clearField(6);

  /// Only lines matching this regular expression.
  @$pb.TagNumber(7)
  $core.String get match => $_getSZ(6);
  @$pb.TagNumber(7)
  set match($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasMatch() => $_has(6);
  @$pb.TagNumber(7)
  void clearMatch() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get sinceOffset => $_getI64(7);
  @$pb.TagNumber(8)
  set sinceOffset($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasSinceOffset() => $_has(7);
  @$pb.TagNumber(8)
  void clearSinceOffset() => $_clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get maxBytes => $_getI64(8);
  @$pb.TagNumber(9)
  set maxBytes($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasMaxBytes() => $_has(8);
  @$pb.TagNumber(9)
  void clearMaxBytes() => $_clearField(9);
}

class AgentCommand_JobCommand extends $pb.GeneratedMessage {
  factory AgentCommand_JobCommand({
    $core.String? id,
    $core.String? action,
    JobSpec? spec,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? secretEnv,
  }) {
    final result = AgentCommand_JobCommand._();
    if (id != null) result.id = id;
    if (action != null) result.action = action;
    if (spec != null) result.spec = spec;
    if (secretEnv != null) result.secretEnv.addEntries(secretEnv);
    return result;
  }

  AgentCommand_JobCommand._();

  factory AgentCommand_JobCommand.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_JobCommand()..mergeFromBuffer(data, registry);
  factory AgentCommand_JobCommand.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_JobCommand()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgentCommand.JobCommand',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: AgentCommand_JobCommand.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'action')
    ..aOM<JobSpec>(3, _omitFieldNames ? '' : 'spec',
        subBuilder: JobSpec.$_createMessage)
    ..m<$core.String, $core.String>(4, _omitFieldNames ? '' : 'secretEnv',
        entryClassName: 'AgentCommand.JobCommand.SecretEnvEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('tether.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_JobCommand clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_JobCommand copyWith(
          void Function(AgentCommand_JobCommand) updates) =>
      super.copyWith((message) => updates(message as AgentCommand_JobCommand))
          as AgentCommand_JobCommand;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AgentCommand_JobCommand() / AgentCommand_JobCommand.new instead')
  static AgentCommand_JobCommand create() => AgentCommand_JobCommand._();
  static $pb.GeneratedMessage $_createMessage() => AgentCommand_JobCommand._();
  @$core.override
  AgentCommand_JobCommand createEmptyInstance() => AgentCommand_JobCommand._();
  @$core.pragma('dart2js:noInline')
  static AgentCommand_JobCommand getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AgentCommand_JobCommand>(
          AgentCommand_JobCommand.$_createMessage);
  static AgentCommand_JobCommand? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  /// start, stop, pause, resume, restart.
  @$pb.TagNumber(2)
  $core.String get action => $_getSZ(1);
  @$pb.TagNumber(2)
  set action($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAction() => $_has(1);
  @$pb.TagNumber(2)
  void clearAction() => $_clearField(2);

  /// For start and restart.
  @$pb.TagNumber(3)
  JobSpec get spec => $_getN(2);
  @$pb.TagNumber(3)
  set spec(JobSpec value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasSpec() => $_has(2);
  @$pb.TagNumber(3)
  void clearSpec() => $_clearField(3);
  @$pb.TagNumber(3)
  JobSpec ensureSpec() => $_ensure(2);

  /// Values for the spec's env_from, read from the project's sealed files
  /// by the hub. The agent keeps them in memory only, for restarts.
  @$pb.TagNumber(4)
  $pb.PbMap<$core.String, $core.String> get secretEnv => $_getMap(3);
}

/// Keeps a remote chat's project folder in step with the hub's repository
/// for it (docs/plans/remote-projects.md). The agent reaches the repository
/// with its own token at <hub>/git/<repo>.git.
class AgentCommand_SyncProject extends $pb.GeneratedMessage {
  factory AgentCommand_SyncProject({
    $core.String? id,
    $core.String? chat,
    $core.String? direction,
    $core.String? cwd,
    $core.String? repo,
    $core.String? branch,
    $core.Iterable<$core.String>? exclude,
  }) {
    final result = AgentCommand_SyncProject._();
    if (id != null) result.id = id;
    if (chat != null) result.chat = chat;
    if (direction != null) result.direction = direction;
    if (cwd != null) result.cwd = cwd;
    if (repo != null) result.repo = repo;
    if (branch != null) result.branch = branch;
    if (exclude != null) result.exclude.addAll(exclude);
    return result;
  }

  AgentCommand_SyncProject._();

  factory AgentCommand_SyncProject.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_SyncProject()..mergeFromBuffer(data, registry);
  factory AgentCommand_SyncProject.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_SyncProject()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgentCommand.SyncProject',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: AgentCommand_SyncProject.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'chat')
    ..aOS(3, _omitFieldNames ? '' : 'direction')
    ..aOS(4, _omitFieldNames ? '' : 'cwd')
    ..aOS(5, _omitFieldNames ? '' : 'repo')
    ..aOS(6, _omitFieldNames ? '' : 'branch')
    ..pPS(7, _omitFieldNames ? '' : 'exclude')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_SyncProject clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_SyncProject copyWith(
          void Function(AgentCommand_SyncProject) updates) =>
      super.copyWith((message) => updates(message as AgentCommand_SyncProject))
          as AgentCommand_SyncProject;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AgentCommand_SyncProject() / AgentCommand_SyncProject.new instead')
  static AgentCommand_SyncProject create() => AgentCommand_SyncProject._();
  static $pb.GeneratedMessage $_createMessage() => AgentCommand_SyncProject._();
  @$core.override
  AgentCommand_SyncProject createEmptyInstance() =>
      AgentCommand_SyncProject._();
  @$core.pragma('dart2js:noInline')
  static AgentCommand_SyncProject getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AgentCommand_SyncProject>(
          AgentCommand_SyncProject.$_createMessage);
  static AgentCommand_SyncProject? _defaultInstance;

  /// Echoed in the SyncResult.
  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get chat => $_getSZ(1);
  @$pb.TagNumber(2)
  set chat($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasChat() => $_has(1);
  @$pb.TagNumber(2)
  void clearChat() => $_clearField(2);

  /// "push": snapshot the folder and send it; "pull": make the folder match.
  @$pb.TagNumber(3)
  $core.String get direction => $_getSZ(2);
  @$pb.TagNumber(3)
  set direction($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDirection() => $_has(2);
  @$pb.TagNumber(3)
  void clearDirection() => $_clearField(3);

  /// The folder on this node; empty on a pull makes one under the agent's
  /// projects folder, named after the repository.
  @$pb.TagNumber(4)
  $core.String get cwd => $_getSZ(3);
  @$pb.TagNumber(4)
  set cwd($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCwd() => $_has(3);
  @$pb.TagNumber(4)
  void clearCwd() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get repo => $_getSZ(4);
  @$pb.TagNumber(5)
  set repo($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRepo() => $_has(4);
  @$pb.TagNumber(5)
  void clearRepo() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get branch => $_getSZ(5);
  @$pb.TagNumber(6)
  set branch($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasBranch() => $_has(5);
  @$pb.TagNumber(6)
  void clearBranch() => $_clearField(6);

  /// Paths in the folder that hold secrets, kept out of the repository.
  @$pb.TagNumber(7)
  $pb.PbList<$core.String> get exclude => $_getList(6);
}

class AgentCommand_StartRun extends $pb.GeneratedMessage {
  factory AgentCommand_StartRun({
    $core.String? session,
    $core.String? cwd,
    $core.String? prompt,
    $core.String? model,
    $core.String? permissionMode,
    $core.String? name,
    $core.String? resume,
    $core.bool? fork,
    $core.bool? createCwd,
    $core.Iterable<Artifact>? attachments,
    $core.bool? scratch,
    $core.String? restoreTranscript,
    $core.String? restoreCodebase,
    $core.String? restoreSnapshot,
    $core.String? systemPrompt,
    AgentProfile? profile,
    $core.String? taskRole,
    $core.String? parentTask,
  }) {
    final result = AgentCommand_StartRun._();
    if (session != null) result.session = session;
    if (cwd != null) result.cwd = cwd;
    if (prompt != null) result.prompt = prompt;
    if (model != null) result.model = model;
    if (permissionMode != null) result.permissionMode = permissionMode;
    if (name != null) result.name = name;
    if (resume != null) result.resume = resume;
    if (fork != null) result.fork = fork;
    if (createCwd != null) result.createCwd = createCwd;
    if (attachments != null) result.attachments.addAll(attachments);
    if (scratch != null) result.scratch = scratch;
    if (restoreTranscript != null) result.restoreTranscript = restoreTranscript;
    if (restoreCodebase != null) result.restoreCodebase = restoreCodebase;
    if (restoreSnapshot != null) result.restoreSnapshot = restoreSnapshot;
    if (systemPrompt != null) result.systemPrompt = systemPrompt;
    if (profile != null) result.profile = profile;
    if (taskRole != null) result.taskRole = taskRole;
    if (parentTask != null) result.parentTask = parentTask;
    return result;
  }

  AgentCommand_StartRun._();

  factory AgentCommand_StartRun.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_StartRun()..mergeFromBuffer(data, registry);
  factory AgentCommand_StartRun.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_StartRun()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgentCommand.StartRun',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: AgentCommand_StartRun.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..aOS(2, _omitFieldNames ? '' : 'cwd')
    ..aOS(3, _omitFieldNames ? '' : 'prompt')
    ..aOS(4, _omitFieldNames ? '' : 'model')
    ..aOS(5, _omitFieldNames ? '' : 'permissionMode')
    ..aOS(6, _omitFieldNames ? '' : 'name')
    ..aOS(7, _omitFieldNames ? '' : 'resume')
    ..aOB(8, _omitFieldNames ? '' : 'fork')
    ..aOB(9, _omitFieldNames ? '' : 'createCwd')
    ..pPM<Artifact>(10, _omitFieldNames ? '' : 'attachments',
        subBuilder: Artifact.$_createMessage)
    ..aOB(11, _omitFieldNames ? '' : 'scratch')
    ..aOS(12, _omitFieldNames ? '' : 'restoreTranscript')
    ..aOS(13, _omitFieldNames ? '' : 'restoreCodebase')
    ..aOS(14, _omitFieldNames ? '' : 'restoreSnapshot')
    ..aOS(15, _omitFieldNames ? '' : 'systemPrompt')
    ..aOM<AgentProfile>(16, _omitFieldNames ? '' : 'profile',
        subBuilder: AgentProfile.$_createMessage)
    ..aOS(17, _omitFieldNames ? '' : 'taskRole')
    ..aOS(18, _omitFieldNames ? '' : 'parentTask')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_StartRun clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_StartRun copyWith(
          void Function(AgentCommand_StartRun) updates) =>
      super.copyWith((message) => updates(message as AgentCommand_StartRun))
          as AgentCommand_StartRun;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AgentCommand_StartRun() / AgentCommand_StartRun.new instead')
  static AgentCommand_StartRun create() => AgentCommand_StartRun._();
  static $pb.GeneratedMessage $_createMessage() => AgentCommand_StartRun._();
  @$core.override
  AgentCommand_StartRun createEmptyInstance() => AgentCommand_StartRun._();
  @$core.pragma('dart2js:noInline')
  static AgentCommand_StartRun getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AgentCommand_StartRun>(
          AgentCommand_StartRun.$_createMessage);
  static AgentCommand_StartRun? _defaultInstance;

  /// Pre-assigned by the hub so clients can subscribe immediately.
  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get cwd => $_getSZ(1);
  @$pb.TagNumber(2)
  set cwd($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCwd() => $_has(1);
  @$pb.TagNumber(2)
  void clearCwd() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get prompt => $_getSZ(2);
  @$pb.TagNumber(3)
  set prompt($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPrompt() => $_has(2);
  @$pb.TagNumber(3)
  void clearPrompt() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get model => $_getSZ(3);
  @$pb.TagNumber(4)
  set model($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasModel() => $_has(3);
  @$pb.TagNumber(4)
  void clearModel() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get permissionMode => $_getSZ(4);
  @$pb.TagNumber(5)
  set permissionMode($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasPermissionMode() => $_has(4);
  @$pb.TagNumber(5)
  void clearPermissionMode() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get name => $_getSZ(5);
  @$pb.TagNumber(6)
  set name($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasName() => $_has(5);
  @$pb.TagNumber(6)
  void clearName() => $_clearField(6);

  /// Resume this existing session instead of starting fresh.
  @$pb.TagNumber(7)
  $core.String get resume => $_getSZ(6);
  @$pb.TagNumber(7)
  set resume($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasResume() => $_has(6);
  @$pb.TagNumber(7)
  void clearResume() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get fork => $_getBF(7);
  @$pb.TagNumber(8)
  set fork($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasFork() => $_has(7);
  @$pb.TagNumber(8)
  void clearFork() => $_clearField(8);

  /// Create cwd first (a new project folder).
  @$pb.TagNumber(9)
  $core.bool get createCwd => $_getBF(8);
  @$pb.TagNumber(9)
  set createCwd($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasCreateCwd() => $_has(8);
  @$pb.TagNumber(9)
  void clearCreateCwd() => $_clearField(9);

  @$pb.TagNumber(10)
  $pb.PbList<Artifact> get attachments => $_getList(9);

  /// Run in <scratch dir>/<session>, created now.
  @$pb.TagNumber(11)
  $core.bool get scratch => $_getBF(10);
  @$pb.TagNumber(11)
  set scratch($core.bool value) => $_setBool(10, value);
  @$pb.TagNumber(11)
  $core.bool hasScratch() => $_has(10);
  @$pb.TagNumber(11)
  void clearScratch() => $_clearField(11);

  /// Put this transcript (an artifact) where Claude Code looks for the
  /// resumed session first: continuing a global session elsewhere.
  @$pb.TagNumber(12)
  $core.String get restoreTranscript => $_getSZ(11);
  @$pb.TagNumber(12)
  set restoreTranscript($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasRestoreTranscript() => $_has(11);
  @$pb.TagNumber(12)
  void clearRestoreTranscript() => $_clearField(12);

  /// Restore this codebase snapshot into <codebases dir>/<codebase> first,
  /// with its .env files; cwd is then relative to that folder.
  @$pb.TagNumber(13)
  $core.String get restoreCodebase => $_getSZ(12);
  @$pb.TagNumber(13)
  set restoreCodebase($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasRestoreCodebase() => $_has(12);
  @$pb.TagNumber(13)
  void clearRestoreCodebase() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.String get restoreSnapshot => $_getSZ(13);
  @$pb.TagNumber(14)
  set restoreSnapshot($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasRestoreSnapshot() => $_has(13);
  @$pb.TagNumber(14)
  void clearRestoreSnapshot() => $_clearField(14);

  /// Passed to Claude Code as --append-system-prompt. Agents before 0.16
  /// ignore it, so the hub only sets it for newer ones.
  @$pb.TagNumber(15)
  $core.String get systemPrompt => $_getSZ(14);
  @$pb.TagNumber(15)
  set systemPrompt($core.String value) => $_setString(14, value);
  @$pb.TagNumber(15)
  $core.bool hasSystemPrompt() => $_has(14);
  @$pb.TagNumber(15)
  void clearSystemPrompt() => $_clearField(15);

  /// The resolved profile the agent should launch.
  @$pb.TagNumber(16)
  AgentProfile get profile => $_getN(15);
  @$pb.TagNumber(16)
  set profile(AgentProfile value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasProfile() => $_has(15);
  @$pb.TagNumber(16)
  void clearProfile() => $_clearField(16);
  @$pb.TagNumber(16)
  AgentProfile ensureProfile() => $_ensure(15);

  @$pb.TagNumber(17)
  $core.String get taskRole => $_getSZ(16);
  @$pb.TagNumber(17)
  set taskRole($core.String value) => $_setString(16, value);
  @$pb.TagNumber(17)
  $core.bool hasTaskRole() => $_has(16);
  @$pb.TagNumber(17)
  void clearTaskRole() => $_clearField(17);

  @$pb.TagNumber(18)
  $core.String get parentTask => $_getSZ(17);
  @$pb.TagNumber(18)
  set parentTask($core.String value) => $_setString(17, value);
  @$pb.TagNumber(18)
  $core.bool hasParentTask() => $_has(17);
  @$pb.TagNumber(18)
  void clearParentTask() => $_clearField(18);
}

class AgentCommand_SendInput extends $pb.GeneratedMessage {
  factory AgentCommand_SendInput({
    $core.String? session,
    $core.String? text,
    $core.Iterable<Artifact>? attachments,
    $core.String? permissionMode,
    $core.String? systemPrompt,
  }) {
    final result = AgentCommand_SendInput._();
    if (session != null) result.session = session;
    if (text != null) result.text = text;
    if (attachments != null) result.attachments.addAll(attachments);
    if (permissionMode != null) result.permissionMode = permissionMode;
    if (systemPrompt != null) result.systemPrompt = systemPrompt;
    return result;
  }

  AgentCommand_SendInput._();

  factory AgentCommand_SendInput.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_SendInput()..mergeFromBuffer(data, registry);
  factory AgentCommand_SendInput.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_SendInput()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgentCommand.SendInput',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: AgentCommand_SendInput.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..aOS(2, _omitFieldNames ? '' : 'text')
    ..pPM<Artifact>(3, _omitFieldNames ? '' : 'attachments',
        subBuilder: Artifact.$_createMessage)
    ..aOS(4, _omitFieldNames ? '' : 'permissionMode')
    ..aOS(5, _omitFieldNames ? '' : 'systemPrompt')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_SendInput clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_SendInput copyWith(
          void Function(AgentCommand_SendInput) updates) =>
      super.copyWith((message) => updates(message as AgentCommand_SendInput))
          as AgentCommand_SendInput;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AgentCommand_SendInput() / AgentCommand_SendInput.new instead')
  static AgentCommand_SendInput create() => AgentCommand_SendInput._();
  static $pb.GeneratedMessage $_createMessage() => AgentCommand_SendInput._();
  @$core.override
  AgentCommand_SendInput createEmptyInstance() => AgentCommand_SendInput._();
  @$core.pragma('dart2js:noInline')
  static AgentCommand_SendInput getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AgentCommand_SendInput>(
          AgentCommand_SendInput.$_createMessage);
  static AgentCommand_SendInput? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get text => $_getSZ(1);
  @$pb.TagNumber(2)
  set text($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasText() => $_has(1);
  @$pb.TagNumber(2)
  void clearText() => $_clearField(2);

  /// Fetched into the session's folder first; the text then lists them.
  @$pb.TagNumber(3)
  $pb.PbList<Artifact> get attachments => $_getList(2);

  /// For a resume, when no process is live: the mode to start in.
  @$pb.TagNumber(4)
  $core.String get permissionMode => $_getSZ(3);
  @$pb.TagNumber(4)
  set permissionMode($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPermissionMode() => $_has(3);
  @$pb.TagNumber(4)
  void clearPermissionMode() => $_clearField(4);

  /// For a resume: StartRun.system_prompt again, since Claude Code doesn't
  /// keep it across --resume.
  @$pb.TagNumber(5)
  $core.String get systemPrompt => $_getSZ(4);
  @$pb.TagNumber(5)
  set systemPrompt($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSystemPrompt() => $_has(4);
  @$pb.TagNumber(5)
  void clearSystemPrompt() => $_clearField(5);
}

class AgentCommand_SyncHistory extends $pb.GeneratedMessage {
  factory AgentCommand_SyncHistory({
    $core.Iterable<HistoryPosition>? positions,
  }) {
    final result = AgentCommand_SyncHistory._();
    if (positions != null) result.positions.addAll(positions);
    return result;
  }

  AgentCommand_SyncHistory._();

  factory AgentCommand_SyncHistory.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_SyncHistory()..mergeFromBuffer(data, registry);
  factory AgentCommand_SyncHistory.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_SyncHistory()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgentCommand.SyncHistory',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: AgentCommand_SyncHistory.$_createMessage)
    ..pPM<HistoryPosition>(1, _omitFieldNames ? '' : 'positions',
        subBuilder: HistoryPosition.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_SyncHistory clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_SyncHistory copyWith(
          void Function(AgentCommand_SyncHistory) updates) =>
      super.copyWith((message) => updates(message as AgentCommand_SyncHistory))
          as AgentCommand_SyncHistory;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AgentCommand_SyncHistory() / AgentCommand_SyncHistory.new instead')
  static AgentCommand_SyncHistory create() => AgentCommand_SyncHistory._();
  static $pb.GeneratedMessage $_createMessage() => AgentCommand_SyncHistory._();
  @$core.override
  AgentCommand_SyncHistory createEmptyInstance() =>
      AgentCommand_SyncHistory._();
  @$core.pragma('dart2js:noInline')
  static AgentCommand_SyncHistory getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AgentCommand_SyncHistory>(
          AgentCommand_SyncHistory.$_createMessage);
  static AgentCommand_SyncHistory? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<HistoryPosition> get positions => $_getList(0);
}

class AgentCommand_HistoryAck extends $pb.GeneratedMessage {
  factory AgentCommand_HistoryAck({
    $core.String? session,
    $core.String? file,
    $fixnum.Int64? offset,
  }) {
    final result = AgentCommand_HistoryAck._();
    if (session != null) result.session = session;
    if (file != null) result.file = file;
    if (offset != null) result.offset = offset;
    return result;
  }

  AgentCommand_HistoryAck._();

  factory AgentCommand_HistoryAck.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_HistoryAck()..mergeFromBuffer(data, registry);
  factory AgentCommand_HistoryAck.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_HistoryAck()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgentCommand.HistoryAck',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: AgentCommand_HistoryAck.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..aOS(2, _omitFieldNames ? '' : 'file')
    ..aInt64(3, _omitFieldNames ? '' : 'offset')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_HistoryAck clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_HistoryAck copyWith(
          void Function(AgentCommand_HistoryAck) updates) =>
      super.copyWith((message) => updates(message as AgentCommand_HistoryAck))
          as AgentCommand_HistoryAck;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AgentCommand_HistoryAck() / AgentCommand_HistoryAck.new instead')
  static AgentCommand_HistoryAck create() => AgentCommand_HistoryAck._();
  static $pb.GeneratedMessage $_createMessage() => AgentCommand_HistoryAck._();
  @$core.override
  AgentCommand_HistoryAck createEmptyInstance() => AgentCommand_HistoryAck._();
  @$core.pragma('dart2js:noInline')
  static AgentCommand_HistoryAck getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AgentCommand_HistoryAck>(
          AgentCommand_HistoryAck.$_createMessage);
  static AgentCommand_HistoryAck? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get file => $_getSZ(1);
  @$pb.TagNumber(2)
  set file($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFile() => $_has(1);
  @$pb.TagNumber(2)
  void clearFile() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get offset => $_getI64(2);
  @$pb.TagNumber(3)
  set offset($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOffset() => $_has(2);
  @$pb.TagNumber(3)
  void clearOffset() => $_clearField(3);
}

class AgentCommand_SelfUpdate extends $pb.GeneratedMessage {
  factory AgentCommand_SelfUpdate({
    $core.String? version,
    UpdateAsset? asset,
  }) {
    final result = AgentCommand_SelfUpdate._();
    if (version != null) result.version = version;
    if (asset != null) result.asset = asset;
    return result;
  }

  AgentCommand_SelfUpdate._();

  factory AgentCommand_SelfUpdate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_SelfUpdate()..mergeFromBuffer(data, registry);
  factory AgentCommand_SelfUpdate.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_SelfUpdate()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgentCommand.SelfUpdate',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: AgentCommand_SelfUpdate.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'version')
    ..aOM<UpdateAsset>(2, _omitFieldNames ? '' : 'asset',
        subBuilder: UpdateAsset.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_SelfUpdate clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_SelfUpdate copyWith(
          void Function(AgentCommand_SelfUpdate) updates) =>
      super.copyWith((message) => updates(message as AgentCommand_SelfUpdate))
          as AgentCommand_SelfUpdate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AgentCommand_SelfUpdate() / AgentCommand_SelfUpdate.new instead')
  static AgentCommand_SelfUpdate create() => AgentCommand_SelfUpdate._();
  static $pb.GeneratedMessage $_createMessage() => AgentCommand_SelfUpdate._();
  @$core.override
  AgentCommand_SelfUpdate createEmptyInstance() => AgentCommand_SelfUpdate._();
  @$core.pragma('dart2js:noInline')
  static AgentCommand_SelfUpdate getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AgentCommand_SelfUpdate>(
          AgentCommand_SelfUpdate.$_createMessage);
  static AgentCommand_SelfUpdate? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get version => $_getSZ(0);
  @$pb.TagNumber(1)
  set version($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearVersion() => $_clearField(1);

  /// url is a path on the hub.
  @$pb.TagNumber(2)
  UpdateAsset get asset => $_getN(1);
  @$pb.TagNumber(2)
  set asset(UpdateAsset value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasAsset() => $_has(1);
  @$pb.TagNumber(2)
  void clearAsset() => $_clearField(2);
  @$pb.TagNumber(2)
  UpdateAsset ensureAsset() => $_ensure(1);
}

class AgentCommand_SetMode extends $pb.GeneratedMessage {
  factory AgentCommand_SetMode({
    $core.String? session,
    $core.String? mode,
  }) {
    final result = AgentCommand_SetMode._();
    if (session != null) result.session = session;
    if (mode != null) result.mode = mode;
    return result;
  }

  AgentCommand_SetMode._();

  factory AgentCommand_SetMode.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_SetMode()..mergeFromBuffer(data, registry);
  factory AgentCommand_SetMode.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_SetMode()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgentCommand.SetMode',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: AgentCommand_SetMode.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..aOS(2, _omitFieldNames ? '' : 'mode')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_SetMode clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_SetMode copyWith(void Function(AgentCommand_SetMode) updates) =>
      super.copyWith((message) => updates(message as AgentCommand_SetMode))
          as AgentCommand_SetMode;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AgentCommand_SetMode() / AgentCommand_SetMode.new instead')
  static AgentCommand_SetMode create() => AgentCommand_SetMode._();
  static $pb.GeneratedMessage $_createMessage() => AgentCommand_SetMode._();
  @$core.override
  AgentCommand_SetMode createEmptyInstance() => AgentCommand_SetMode._();
  @$core.pragma('dart2js:noInline')
  static AgentCommand_SetMode getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AgentCommand_SetMode>(
          AgentCommand_SetMode.$_createMessage);
  static AgentCommand_SetMode? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get mode => $_getSZ(1);
  @$pb.TagNumber(2)
  set mode($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMode() => $_has(1);
  @$pb.TagNumber(2)
  void clearMode() => $_clearField(2);
}

class AgentCommand_Interrupt extends $pb.GeneratedMessage {
  factory AgentCommand_Interrupt({
    $core.String? session,
  }) {
    final result = AgentCommand_Interrupt._();
    if (session != null) result.session = session;
    return result;
  }

  AgentCommand_Interrupt._();

  factory AgentCommand_Interrupt.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_Interrupt()..mergeFromBuffer(data, registry);
  factory AgentCommand_Interrupt.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_Interrupt()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgentCommand.Interrupt',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: AgentCommand_Interrupt.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_Interrupt clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_Interrupt copyWith(
          void Function(AgentCommand_Interrupt) updates) =>
      super.copyWith((message) => updates(message as AgentCommand_Interrupt))
          as AgentCommand_Interrupt;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AgentCommand_Interrupt() / AgentCommand_Interrupt.new instead')
  static AgentCommand_Interrupt create() => AgentCommand_Interrupt._();
  static $pb.GeneratedMessage $_createMessage() => AgentCommand_Interrupt._();
  @$core.override
  AgentCommand_Interrupt createEmptyInstance() => AgentCommand_Interrupt._();
  @$core.pragma('dart2js:noInline')
  static AgentCommand_Interrupt getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AgentCommand_Interrupt>(
          AgentCommand_Interrupt.$_createMessage);
  static AgentCommand_Interrupt? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);
}

class AgentCommand_Mirror extends $pb.GeneratedMessage {
  factory AgentCommand_Mirror({
    $core.String? session,
    $fixnum.Int64? fromOffset,
  }) {
    final result = AgentCommand_Mirror._();
    if (session != null) result.session = session;
    if (fromOffset != null) result.fromOffset = fromOffset;
    return result;
  }

  AgentCommand_Mirror._();

  factory AgentCommand_Mirror.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_Mirror()..mergeFromBuffer(data, registry);
  factory AgentCommand_Mirror.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_Mirror()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgentCommand.Mirror',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: AgentCommand_Mirror.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..aInt64(2, _omitFieldNames ? '' : 'fromOffset')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_Mirror clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_Mirror copyWith(void Function(AgentCommand_Mirror) updates) =>
      super.copyWith((message) => updates(message as AgentCommand_Mirror))
          as AgentCommand_Mirror;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use AgentCommand_Mirror() / AgentCommand_Mirror.new instead')
  static AgentCommand_Mirror create() => AgentCommand_Mirror._();
  static $pb.GeneratedMessage $_createMessage() => AgentCommand_Mirror._();
  @$core.override
  AgentCommand_Mirror createEmptyInstance() => AgentCommand_Mirror._();
  @$core.pragma('dart2js:noInline')
  static AgentCommand_Mirror getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AgentCommand_Mirror>(
          AgentCommand_Mirror.$_createMessage);
  static AgentCommand_Mirror? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get fromOffset => $_getI64(1);
  @$pb.TagNumber(2)
  set fromOffset($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFromOffset() => $_has(1);
  @$pb.TagNumber(2)
  void clearFromOffset() => $_clearField(2);
}

class AgentCommand_StopMirror extends $pb.GeneratedMessage {
  factory AgentCommand_StopMirror({
    $core.String? session,
  }) {
    final result = AgentCommand_StopMirror._();
    if (session != null) result.session = session;
    return result;
  }

  AgentCommand_StopMirror._();

  factory AgentCommand_StopMirror.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_StopMirror()..mergeFromBuffer(data, registry);
  factory AgentCommand_StopMirror.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_StopMirror()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgentCommand.StopMirror',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: AgentCommand_StopMirror.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_StopMirror clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_StopMirror copyWith(
          void Function(AgentCommand_StopMirror) updates) =>
      super.copyWith((message) => updates(message as AgentCommand_StopMirror))
          as AgentCommand_StopMirror;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AgentCommand_StopMirror() / AgentCommand_StopMirror.new instead')
  static AgentCommand_StopMirror create() => AgentCommand_StopMirror._();
  static $pb.GeneratedMessage $_createMessage() => AgentCommand_StopMirror._();
  @$core.override
  AgentCommand_StopMirror createEmptyInstance() => AgentCommand_StopMirror._();
  @$core.pragma('dart2js:noInline')
  static AgentCommand_StopMirror getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AgentCommand_StopMirror>(
          AgentCommand_StopMirror.$_createMessage);
  static AgentCommand_StopMirror? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);
}

class AgentCommand_Stop extends $pb.GeneratedMessage {
  factory AgentCommand_Stop({
    $core.String? session,
  }) {
    final result = AgentCommand_Stop._();
    if (session != null) result.session = session;
    return result;
  }

  AgentCommand_Stop._();

  factory AgentCommand_Stop.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_Stop()..mergeFromBuffer(data, registry);
  factory AgentCommand_Stop.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_Stop()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgentCommand.Stop',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: AgentCommand_Stop.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_Stop clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_Stop copyWith(void Function(AgentCommand_Stop) updates) =>
      super.copyWith((message) => updates(message as AgentCommand_Stop))
          as AgentCommand_Stop;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AgentCommand_Stop() / AgentCommand_Stop.new instead')
  static AgentCommand_Stop create() => AgentCommand_Stop._();
  static $pb.GeneratedMessage $_createMessage() => AgentCommand_Stop._();
  @$core.override
  AgentCommand_Stop createEmptyInstance() => AgentCommand_Stop._();
  @$core.pragma('dart2js:noInline')
  static AgentCommand_Stop getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AgentCommand_Stop>(
          AgentCommand_Stop.$_createMessage);
  static AgentCommand_Stop? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);
}

class AgentCommand_Forget extends $pb.GeneratedMessage {
  factory AgentCommand_Forget({
    $core.String? session,
  }) {
    final result = AgentCommand_Forget._();
    if (session != null) result.session = session;
    return result;
  }

  AgentCommand_Forget._();

  factory AgentCommand_Forget.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_Forget()..mergeFromBuffer(data, registry);
  factory AgentCommand_Forget.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_Forget()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgentCommand.Forget',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: AgentCommand_Forget.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_Forget clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_Forget copyWith(void Function(AgentCommand_Forget) updates) =>
      super.copyWith((message) => updates(message as AgentCommand_Forget))
          as AgentCommand_Forget;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use AgentCommand_Forget() / AgentCommand_Forget.new instead')
  static AgentCommand_Forget create() => AgentCommand_Forget._();
  static $pb.GeneratedMessage $_createMessage() => AgentCommand_Forget._();
  @$core.override
  AgentCommand_Forget createEmptyInstance() => AgentCommand_Forget._();
  @$core.pragma('dart2js:noInline')
  static AgentCommand_Forget getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AgentCommand_Forget>(
          AgentCommand_Forget.$_createMessage);
  static AgentCommand_Forget? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);
}

class AgentCommand_UploadTranscript extends $pb.GeneratedMessage {
  factory AgentCommand_UploadTranscript({
    $core.String? session,
  }) {
    final result = AgentCommand_UploadTranscript._();
    if (session != null) result.session = session;
    return result;
  }

  AgentCommand_UploadTranscript._();

  factory AgentCommand_UploadTranscript.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_UploadTranscript()..mergeFromBuffer(data, registry);
  factory AgentCommand_UploadTranscript.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_UploadTranscript()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgentCommand.UploadTranscript',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: AgentCommand_UploadTranscript.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_UploadTranscript clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_UploadTranscript copyWith(
          void Function(AgentCommand_UploadTranscript) updates) =>
      super.copyWith(
              (message) => updates(message as AgentCommand_UploadTranscript))
          as AgentCommand_UploadTranscript;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AgentCommand_UploadTranscript() / AgentCommand_UploadTranscript.new instead')
  static AgentCommand_UploadTranscript create() =>
      AgentCommand_UploadTranscript._();
  static $pb.GeneratedMessage $_createMessage() =>
      AgentCommand_UploadTranscript._();
  @$core.override
  AgentCommand_UploadTranscript createEmptyInstance() =>
      AgentCommand_UploadTranscript._();
  @$core.pragma('dart2js:noInline')
  static AgentCommand_UploadTranscript getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AgentCommand_UploadTranscript>(
          AgentCommand_UploadTranscript.$_createMessage);
  static AgentCommand_UploadTranscript? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);
}

class AgentCommand_SnapshotCodebase extends $pb.GeneratedMessage {
  factory AgentCommand_SnapshotCodebase({
    Codebase? codebase,
    $core.String? session,
  }) {
    final result = AgentCommand_SnapshotCodebase._();
    if (codebase != null) result.codebase = codebase;
    if (session != null) result.session = session;
    return result;
  }

  AgentCommand_SnapshotCodebase._();

  factory AgentCommand_SnapshotCodebase.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_SnapshotCodebase()..mergeFromBuffer(data, registry);
  factory AgentCommand_SnapshotCodebase.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_SnapshotCodebase()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgentCommand.SnapshotCodebase',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: AgentCommand_SnapshotCodebase.$_createMessage)
    ..aOM<Codebase>(1, _omitFieldNames ? '' : 'codebase',
        subBuilder: Codebase.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'session')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_SnapshotCodebase clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_SnapshotCodebase copyWith(
          void Function(AgentCommand_SnapshotCodebase) updates) =>
      super.copyWith(
              (message) => updates(message as AgentCommand_SnapshotCodebase))
          as AgentCommand_SnapshotCodebase;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AgentCommand_SnapshotCodebase() / AgentCommand_SnapshotCodebase.new instead')
  static AgentCommand_SnapshotCodebase create() =>
      AgentCommand_SnapshotCodebase._();
  static $pb.GeneratedMessage $_createMessage() =>
      AgentCommand_SnapshotCodebase._();
  @$core.override
  AgentCommand_SnapshotCodebase createEmptyInstance() =>
      AgentCommand_SnapshotCodebase._();
  @$core.pragma('dart2js:noInline')
  static AgentCommand_SnapshotCodebase getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AgentCommand_SnapshotCodebase>(
          AgentCommand_SnapshotCodebase.$_createMessage);
  static AgentCommand_SnapshotCodebase? _defaultInstance;

  @$pb.TagNumber(1)
  Codebase get codebase => $_getN(0);
  @$pb.TagNumber(1)
  set codebase(Codebase value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasCodebase() => $_has(0);
  @$pb.TagNumber(1)
  void clearCodebase() => $_clearField(1);
  @$pb.TagNumber(1)
  Codebase ensureCodebase() => $_ensure(0);

  /// The session it's taken for, if any.
  @$pb.TagNumber(2)
  $core.String get session => $_getSZ(1);
  @$pb.TagNumber(2)
  set session($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSession() => $_has(1);
  @$pb.TagNumber(2)
  void clearSession() => $_clearField(2);
}

class AgentCommand_ScanCodebases extends $pb.GeneratedMessage {
  factory AgentCommand_ScanCodebases({
    $core.Iterable<$core.String>? roots,
  }) {
    final result = AgentCommand_ScanCodebases._();
    if (roots != null) result.roots.addAll(roots);
    return result;
  }

  AgentCommand_ScanCodebases._();

  factory AgentCommand_ScanCodebases.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_ScanCodebases()..mergeFromBuffer(data, registry);
  factory AgentCommand_ScanCodebases.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_ScanCodebases()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgentCommand.ScanCodebases',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: AgentCommand_ScanCodebases.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'roots')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_ScanCodebases clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_ScanCodebases copyWith(
          void Function(AgentCommand_ScanCodebases) updates) =>
      super.copyWith(
              (message) => updates(message as AgentCommand_ScanCodebases))
          as AgentCommand_ScanCodebases;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AgentCommand_ScanCodebases() / AgentCommand_ScanCodebases.new instead')
  static AgentCommand_ScanCodebases create() => AgentCommand_ScanCodebases._();
  static $pb.GeneratedMessage $_createMessage() =>
      AgentCommand_ScanCodebases._();
  @$core.override
  AgentCommand_ScanCodebases createEmptyInstance() =>
      AgentCommand_ScanCodebases._();
  @$core.pragma('dart2js:noInline')
  static AgentCommand_ScanCodebases getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AgentCommand_ScanCodebases>(
          AgentCommand_ScanCodebases.$_createMessage);
  static AgentCommand_ScanCodebases? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get roots => $_getList(0);
}

class AgentCommand_CaptureScreen extends $pb.GeneratedMessage {
  factory AgentCommand_CaptureScreen({
    $core.String? session,
  }) {
    final result = AgentCommand_CaptureScreen._();
    if (session != null) result.session = session;
    return result;
  }

  AgentCommand_CaptureScreen._();

  factory AgentCommand_CaptureScreen.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_CaptureScreen()..mergeFromBuffer(data, registry);
  factory AgentCommand_CaptureScreen.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_CaptureScreen()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgentCommand.CaptureScreen',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: AgentCommand_CaptureScreen.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_CaptureScreen clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_CaptureScreen copyWith(
          void Function(AgentCommand_CaptureScreen) updates) =>
      super.copyWith(
              (message) => updates(message as AgentCommand_CaptureScreen))
          as AgentCommand_CaptureScreen;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AgentCommand_CaptureScreen() / AgentCommand_CaptureScreen.new instead')
  static AgentCommand_CaptureScreen create() => AgentCommand_CaptureScreen._();
  static $pb.GeneratedMessage $_createMessage() =>
      AgentCommand_CaptureScreen._();
  @$core.override
  AgentCommand_CaptureScreen createEmptyInstance() =>
      AgentCommand_CaptureScreen._();
  @$core.pragma('dart2js:noInline')
  static AgentCommand_CaptureScreen getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AgentCommand_CaptureScreen>(
          AgentCommand_CaptureScreen.$_createMessage);
  static AgentCommand_CaptureScreen? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);
}

class AgentCommand_BackupSessions extends $pb.GeneratedMessage {
  factory AgentCommand_BackupSessions({
    $core.Iterable<$core.MapEntry<$core.String, $fixnum.Int64>>? stored,
  }) {
    final result = AgentCommand_BackupSessions._();
    if (stored != null) result.stored.addEntries(stored);
    return result;
  }

  AgentCommand_BackupSessions._();

  factory AgentCommand_BackupSessions.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_BackupSessions()..mergeFromBuffer(data, registry);
  factory AgentCommand_BackupSessions.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_BackupSessions()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgentCommand.BackupSessions',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: AgentCommand_BackupSessions.$_createMessage)
    ..m<$core.String, $fixnum.Int64>(1, _omitFieldNames ? '' : 'stored',
        entryClassName: 'AgentCommand.BackupSessions.StoredEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.O6,
        packageName: const $pb.PackageName('tether.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_BackupSessions clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_BackupSessions copyWith(
          void Function(AgentCommand_BackupSessions) updates) =>
      super.copyWith(
              (message) => updates(message as AgentCommand_BackupSessions))
          as AgentCommand_BackupSessions;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AgentCommand_BackupSessions() / AgentCommand_BackupSessions.new instead')
  static AgentCommand_BackupSessions create() =>
      AgentCommand_BackupSessions._();
  static $pb.GeneratedMessage $_createMessage() =>
      AgentCommand_BackupSessions._();
  @$core.override
  AgentCommand_BackupSessions createEmptyInstance() =>
      AgentCommand_BackupSessions._();
  @$core.pragma('dart2js:noInline')
  static AgentCommand_BackupSessions getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AgentCommand_BackupSessions>(
          AgentCommand_BackupSessions.$_createMessage);
  static AgentCommand_BackupSessions? _defaultInstance;

  /// Session -> bytes of its transcript the hub has; unchanged ones are skipped.
  @$pb.TagNumber(1)
  $pb.PbMap<$core.String, $fixnum.Int64> get stored => $_getMap(0);
}

/// Into <cwd>/.tether/attachments/<name>, checked against its sha256.
class AgentCommand_FetchAttachment extends $pb.GeneratedMessage {
  factory AgentCommand_FetchAttachment({
    $core.String? session,
    $core.String? cwd,
    Artifact? artifact,
  }) {
    final result = AgentCommand_FetchAttachment._();
    if (session != null) result.session = session;
    if (cwd != null) result.cwd = cwd;
    if (artifact != null) result.artifact = artifact;
    return result;
  }

  AgentCommand_FetchAttachment._();

  factory AgentCommand_FetchAttachment.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_FetchAttachment()..mergeFromBuffer(data, registry);
  factory AgentCommand_FetchAttachment.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand_FetchAttachment()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgentCommand.FetchAttachment',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: AgentCommand_FetchAttachment.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..aOS(2, _omitFieldNames ? '' : 'cwd')
    ..aOM<Artifact>(3, _omitFieldNames ? '' : 'artifact',
        subBuilder: Artifact.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_FetchAttachment clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand_FetchAttachment copyWith(
          void Function(AgentCommand_FetchAttachment) updates) =>
      super.copyWith(
              (message) => updates(message as AgentCommand_FetchAttachment))
          as AgentCommand_FetchAttachment;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AgentCommand_FetchAttachment() / AgentCommand_FetchAttachment.new instead')
  static AgentCommand_FetchAttachment create() =>
      AgentCommand_FetchAttachment._();
  static $pb.GeneratedMessage $_createMessage() =>
      AgentCommand_FetchAttachment._();
  @$core.override
  AgentCommand_FetchAttachment createEmptyInstance() =>
      AgentCommand_FetchAttachment._();
  @$core.pragma('dart2js:noInline')
  static AgentCommand_FetchAttachment getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AgentCommand_FetchAttachment>(
          AgentCommand_FetchAttachment.$_createMessage);
  static AgentCommand_FetchAttachment? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get cwd => $_getSZ(1);
  @$pb.TagNumber(2)
  set cwd($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCwd() => $_has(1);
  @$pb.TagNumber(2)
  void clearCwd() => $_clearField(2);

  @$pb.TagNumber(3)
  Artifact get artifact => $_getN(2);
  @$pb.TagNumber(3)
  set artifact(Artifact value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasArtifact() => $_has(2);
  @$pb.TagNumber(3)
  void clearArtifact() => $_clearField(3);
  @$pb.TagNumber(3)
  Artifact ensureArtifact() => $_ensure(2);
}

enum AgentCommand_Op {
  start,
  send,
  interrupt,
  mirror,
  stopMirror,
  stop,
  forget,
  uploadTranscript,
  snapshot,
  scan,
  fetch,
  keys,
  capture,
  setMode,
  backup,
  selfUpdate,
  syncHistory,
  historyAck,
  syncProject,
  job,
  exec,
  file,
  logQuery,
  notSet
}

class AgentCommand extends $pb.GeneratedMessage {
  factory AgentCommand({
    AgentCommand_StartRun? start,
    AgentCommand_SendInput? send,
    AgentCommand_Interrupt? interrupt,
    AgentCommand_Mirror? mirror,
    AgentCommand_StopMirror? stopMirror,
    AgentCommand_Stop? stop,
    AgentCommand_Forget? forget,
    AgentCommand_UploadTranscript? uploadTranscript,
    AgentCommand_SnapshotCodebase? snapshot,
    AgentCommand_ScanCodebases? scan,
    AgentCommand_FetchAttachment? fetch,
    SendKeys? keys,
    AgentCommand_CaptureScreen? capture,
    AgentCommand_SetMode? setMode,
    AgentCommand_BackupSessions? backup,
    AgentCommand_SelfUpdate? selfUpdate,
    AgentCommand_SyncHistory? syncHistory,
    AgentCommand_HistoryAck? historyAck,
    AgentCommand_SyncProject? syncProject,
    AgentCommand_JobCommand? job,
    AgentCommand_Exec? exec,
    AgentCommand_FileOp? file,
    AgentCommand_JobLogQuery? logQuery,
  }) {
    final result = AgentCommand._();
    if (start != null) result.start = start;
    if (send != null) result.send = send;
    if (interrupt != null) result.interrupt = interrupt;
    if (mirror != null) result.mirror = mirror;
    if (stopMirror != null) result.stopMirror = stopMirror;
    if (stop != null) result.stop = stop;
    if (forget != null) result.forget = forget;
    if (uploadTranscript != null) result.uploadTranscript = uploadTranscript;
    if (snapshot != null) result.snapshot = snapshot;
    if (scan != null) result.scan = scan;
    if (fetch != null) result.fetch = fetch;
    if (keys != null) result.keys = keys;
    if (capture != null) result.capture = capture;
    if (setMode != null) result.setMode = setMode;
    if (backup != null) result.backup = backup;
    if (selfUpdate != null) result.selfUpdate = selfUpdate;
    if (syncHistory != null) result.syncHistory = syncHistory;
    if (historyAck != null) result.historyAck = historyAck;
    if (syncProject != null) result.syncProject = syncProject;
    if (job != null) result.job = job;
    if (exec != null) result.exec = exec;
    if (file != null) result.file = file;
    if (logQuery != null) result.logQuery = logQuery;
    return result;
  }

  AgentCommand._();

  factory AgentCommand.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand()..mergeFromBuffer(data, registry);
  factory AgentCommand.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AgentCommand()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, AgentCommand_Op> _AgentCommand_OpByTag = {
    1: AgentCommand_Op.start,
    2: AgentCommand_Op.send,
    3: AgentCommand_Op.interrupt,
    4: AgentCommand_Op.mirror,
    5: AgentCommand_Op.stopMirror,
    6: AgentCommand_Op.stop,
    7: AgentCommand_Op.forget,
    8: AgentCommand_Op.uploadTranscript,
    9: AgentCommand_Op.snapshot,
    10: AgentCommand_Op.scan,
    11: AgentCommand_Op.fetch,
    12: AgentCommand_Op.keys,
    13: AgentCommand_Op.capture,
    14: AgentCommand_Op.setMode,
    15: AgentCommand_Op.backup,
    16: AgentCommand_Op.selfUpdate,
    17: AgentCommand_Op.syncHistory,
    18: AgentCommand_Op.historyAck,
    19: AgentCommand_Op.syncProject,
    20: AgentCommand_Op.job,
    21: AgentCommand_Op.exec,
    22: AgentCommand_Op.file,
    23: AgentCommand_Op.logQuery,
    0: AgentCommand_Op.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AgentCommand',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: AgentCommand.$_createMessage)
    ..oo(0, [
      1,
      2,
      3,
      4,
      5,
      6,
      7,
      8,
      9,
      10,
      11,
      12,
      13,
      14,
      15,
      16,
      17,
      18,
      19,
      20,
      21,
      22,
      23
    ])
    ..aOM<AgentCommand_StartRun>(1, _omitFieldNames ? '' : 'start',
        subBuilder: AgentCommand_StartRun.$_createMessage)
    ..aOM<AgentCommand_SendInput>(2, _omitFieldNames ? '' : 'send',
        subBuilder: AgentCommand_SendInput.$_createMessage)
    ..aOM<AgentCommand_Interrupt>(3, _omitFieldNames ? '' : 'interrupt',
        subBuilder: AgentCommand_Interrupt.$_createMessage)
    ..aOM<AgentCommand_Mirror>(4, _omitFieldNames ? '' : 'mirror',
        subBuilder: AgentCommand_Mirror.$_createMessage)
    ..aOM<AgentCommand_StopMirror>(5, _omitFieldNames ? '' : 'stopMirror',
        subBuilder: AgentCommand_StopMirror.$_createMessage)
    ..aOM<AgentCommand_Stop>(6, _omitFieldNames ? '' : 'stop',
        subBuilder: AgentCommand_Stop.$_createMessage)
    ..aOM<AgentCommand_Forget>(7, _omitFieldNames ? '' : 'forget',
        subBuilder: AgentCommand_Forget.$_createMessage)
    ..aOM<AgentCommand_UploadTranscript>(
        8, _omitFieldNames ? '' : 'uploadTranscript',
        subBuilder: AgentCommand_UploadTranscript.$_createMessage)
    ..aOM<AgentCommand_SnapshotCodebase>(9, _omitFieldNames ? '' : 'snapshot',
        subBuilder: AgentCommand_SnapshotCodebase.$_createMessage)
    ..aOM<AgentCommand_ScanCodebases>(10, _omitFieldNames ? '' : 'scan',
        subBuilder: AgentCommand_ScanCodebases.$_createMessage)
    ..aOM<AgentCommand_FetchAttachment>(11, _omitFieldNames ? '' : 'fetch',
        subBuilder: AgentCommand_FetchAttachment.$_createMessage)
    ..aOM<SendKeys>(12, _omitFieldNames ? '' : 'keys',
        subBuilder: SendKeys.$_createMessage)
    ..aOM<AgentCommand_CaptureScreen>(13, _omitFieldNames ? '' : 'capture',
        subBuilder: AgentCommand_CaptureScreen.$_createMessage)
    ..aOM<AgentCommand_SetMode>(14, _omitFieldNames ? '' : 'setMode',
        subBuilder: AgentCommand_SetMode.$_createMessage)
    ..aOM<AgentCommand_BackupSessions>(15, _omitFieldNames ? '' : 'backup',
        subBuilder: AgentCommand_BackupSessions.$_createMessage)
    ..aOM<AgentCommand_SelfUpdate>(16, _omitFieldNames ? '' : 'selfUpdate',
        subBuilder: AgentCommand_SelfUpdate.$_createMessage)
    ..aOM<AgentCommand_SyncHistory>(17, _omitFieldNames ? '' : 'syncHistory',
        subBuilder: AgentCommand_SyncHistory.$_createMessage)
    ..aOM<AgentCommand_HistoryAck>(18, _omitFieldNames ? '' : 'historyAck',
        subBuilder: AgentCommand_HistoryAck.$_createMessage)
    ..aOM<AgentCommand_SyncProject>(19, _omitFieldNames ? '' : 'syncProject',
        subBuilder: AgentCommand_SyncProject.$_createMessage)
    ..aOM<AgentCommand_JobCommand>(20, _omitFieldNames ? '' : 'job',
        subBuilder: AgentCommand_JobCommand.$_createMessage)
    ..aOM<AgentCommand_Exec>(21, _omitFieldNames ? '' : 'exec',
        subBuilder: AgentCommand_Exec.$_createMessage)
    ..aOM<AgentCommand_FileOp>(22, _omitFieldNames ? '' : 'file',
        subBuilder: AgentCommand_FileOp.$_createMessage)
    ..aOM<AgentCommand_JobLogQuery>(23, _omitFieldNames ? '' : 'logQuery',
        subBuilder: AgentCommand_JobLogQuery.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AgentCommand copyWith(void Function(AgentCommand) updates) =>
      super.copyWith((message) => updates(message as AgentCommand))
          as AgentCommand;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AgentCommand() / AgentCommand.new instead')
  static AgentCommand create() => AgentCommand._();
  static $pb.GeneratedMessage $_createMessage() => AgentCommand._();
  @$core.override
  AgentCommand createEmptyInstance() => AgentCommand._();
  @$core.pragma('dart2js:noInline')
  static AgentCommand getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AgentCommand>(
          AgentCommand.$_createMessage);
  static AgentCommand? _defaultInstance;

  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  @$pb.TagNumber(6)
  @$pb.TagNumber(7)
  @$pb.TagNumber(8)
  @$pb.TagNumber(9)
  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  @$pb.TagNumber(13)
  @$pb.TagNumber(14)
  @$pb.TagNumber(15)
  @$pb.TagNumber(16)
  @$pb.TagNumber(17)
  @$pb.TagNumber(18)
  @$pb.TagNumber(19)
  @$pb.TagNumber(20)
  @$pb.TagNumber(21)
  @$pb.TagNumber(22)
  @$pb.TagNumber(23)
  AgentCommand_Op whichOp() => _AgentCommand_OpByTag[$_whichOneof(0)]!;
  @$pb.TagNumber(1)
  @$pb.TagNumber(2)
  @$pb.TagNumber(3)
  @$pb.TagNumber(4)
  @$pb.TagNumber(5)
  @$pb.TagNumber(6)
  @$pb.TagNumber(7)
  @$pb.TagNumber(8)
  @$pb.TagNumber(9)
  @$pb.TagNumber(10)
  @$pb.TagNumber(11)
  @$pb.TagNumber(12)
  @$pb.TagNumber(13)
  @$pb.TagNumber(14)
  @$pb.TagNumber(15)
  @$pb.TagNumber(16)
  @$pb.TagNumber(17)
  @$pb.TagNumber(18)
  @$pb.TagNumber(19)
  @$pb.TagNumber(20)
  @$pb.TagNumber(21)
  @$pb.TagNumber(22)
  @$pb.TagNumber(23)
  void clearOp() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  AgentCommand_StartRun get start => $_getN(0);
  @$pb.TagNumber(1)
  set start(AgentCommand_StartRun value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasStart() => $_has(0);
  @$pb.TagNumber(1)
  void clearStart() => $_clearField(1);
  @$pb.TagNumber(1)
  AgentCommand_StartRun ensureStart() => $_ensure(0);

  @$pb.TagNumber(2)
  AgentCommand_SendInput get send => $_getN(1);
  @$pb.TagNumber(2)
  set send(AgentCommand_SendInput value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSend() => $_has(1);
  @$pb.TagNumber(2)
  void clearSend() => $_clearField(2);
  @$pb.TagNumber(2)
  AgentCommand_SendInput ensureSend() => $_ensure(1);

  @$pb.TagNumber(3)
  AgentCommand_Interrupt get interrupt => $_getN(2);
  @$pb.TagNumber(3)
  set interrupt(AgentCommand_Interrupt value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasInterrupt() => $_has(2);
  @$pb.TagNumber(3)
  void clearInterrupt() => $_clearField(3);
  @$pb.TagNumber(3)
  AgentCommand_Interrupt ensureInterrupt() => $_ensure(2);

  @$pb.TagNumber(4)
  AgentCommand_Mirror get mirror => $_getN(3);
  @$pb.TagNumber(4)
  set mirror(AgentCommand_Mirror value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasMirror() => $_has(3);
  @$pb.TagNumber(4)
  void clearMirror() => $_clearField(4);
  @$pb.TagNumber(4)
  AgentCommand_Mirror ensureMirror() => $_ensure(3);

  @$pb.TagNumber(5)
  AgentCommand_StopMirror get stopMirror => $_getN(4);
  @$pb.TagNumber(5)
  set stopMirror(AgentCommand_StopMirror value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasStopMirror() => $_has(4);
  @$pb.TagNumber(5)
  void clearStopMirror() => $_clearField(5);
  @$pb.TagNumber(5)
  AgentCommand_StopMirror ensureStopMirror() => $_ensure(4);

  @$pb.TagNumber(6)
  AgentCommand_Stop get stop => $_getN(5);
  @$pb.TagNumber(6)
  set stop(AgentCommand_Stop value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasStop() => $_has(5);
  @$pb.TagNumber(6)
  void clearStop() => $_clearField(6);
  @$pb.TagNumber(6)
  AgentCommand_Stop ensureStop() => $_ensure(5);

  /// Delete a scratch session's folder and transcript (retention).
  @$pb.TagNumber(7)
  AgentCommand_Forget get forget => $_getN(6);
  @$pb.TagNumber(7)
  set forget(AgentCommand_Forget value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasForget() => $_has(6);
  @$pb.TagNumber(7)
  void clearForget() => $_clearField(7);
  @$pb.TagNumber(7)
  AgentCommand_Forget ensureForget() => $_ensure(6);

  /// Upload the session's whole transcript to the artifact store.
  @$pb.TagNumber(8)
  AgentCommand_UploadTranscript get uploadTranscript => $_getN(7);
  @$pb.TagNumber(8)
  set uploadTranscript(AgentCommand_UploadTranscript value) =>
      $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasUploadTranscript() => $_has(7);
  @$pb.TagNumber(8)
  void clearUploadTranscript() => $_clearField(8);
  @$pb.TagNumber(8)
  AgentCommand_UploadTranscript ensureUploadTranscript() => $_ensure(7);

  /// Snapshot a codebase into the hub, and its .env files into the vault.
  @$pb.TagNumber(9)
  AgentCommand_SnapshotCodebase get snapshot => $_getN(8);
  @$pb.TagNumber(9)
  set snapshot(AgentCommand_SnapshotCodebase value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasSnapshot() => $_has(8);
  @$pb.TagNumber(9)
  void clearSnapshot() => $_clearField(9);
  @$pb.TagNumber(9)
  AgentCommand_SnapshotCodebase ensureSnapshot() => $_ensure(8);

  /// Report the codebases directly under these workspace roots.
  @$pb.TagNumber(10)
  AgentCommand_ScanCodebases get scan => $_getN(9);
  @$pb.TagNumber(10)
  set scan(AgentCommand_ScanCodebases value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasScan() => $_has(9);
  @$pb.TagNumber(10)
  void clearScan() => $_clearField(10);
  @$pb.TagNumber(10)
  AgentCommand_ScanCodebases ensureScan() => $_ensure(9);

  /// Download a file attached to a session into its folder.
  @$pb.TagNumber(11)
  AgentCommand_FetchAttachment get fetch => $_getN(10);
  @$pb.TagNumber(11)
  set fetch(AgentCommand_FetchAttachment value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasFetch() => $_has(10);
  @$pb.TagNumber(11)
  void clearFetch() => $_clearField(11);
  @$pb.TagNumber(11)
  AgentCommand_FetchAttachment ensureFetch() => $_ensure(10);

  /// Press keys in the session's terminal: the way out of anything Tether
  /// can't parse.
  @$pb.TagNumber(12)
  SendKeys get keys => $_getN(11);
  @$pb.TagNumber(12)
  set keys(SendKeys value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasKeys() => $_has(11);
  @$pb.TagNumber(12)
  void clearKeys() => $_clearField(12);
  @$pb.TagNumber(12)
  SendKeys ensureKeys() => $_ensure(11);

  /// Read the session's terminal screen; answered with a ScreenSnapshot.
  @$pb.TagNumber(13)
  AgentCommand_CaptureScreen get capture => $_getN(12);
  @$pb.TagNumber(13)
  set capture(AgentCommand_CaptureScreen value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasCapture() => $_has(12);
  @$pb.TagNumber(13)
  void clearCapture() => $_clearField(13);
  @$pb.TagNumber(13)
  AgentCommand_CaptureScreen ensureCapture() => $_ensure(12);

  /// Switch a live session's permission mode; answered with a ModeResult.
  @$pb.TagNumber(14)
  AgentCommand_SetMode get setMode => $_getN(13);
  @$pb.TagNumber(14)
  set setMode(AgentCommand_SetMode value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasSetMode() => $_has(13);
  @$pb.TagNumber(14)
  void clearSetMode() => $_clearField(14);
  @$pb.TagNumber(14)
  AgentCommand_SetMode ensureSetMode() => $_ensure(13);

  /// Upload the transcripts that changed since the hub's copy.
  @$pb.TagNumber(15)
  AgentCommand_BackupSessions get backup => $_getN(14);
  @$pb.TagNumber(15)
  set backup(AgentCommand_BackupSessions value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasBackup() => $_has(14);
  @$pb.TagNumber(15)
  void clearBackup() => $_clearField(15);
  @$pb.TagNumber(15)
  AgentCommand_BackupSessions ensureBackup() => $_ensure(14);

  /// Replace the agent's own binary with a newer release, then restart.
  @$pb.TagNumber(16)
  AgentCommand_SelfUpdate get selfUpdate => $_getN(15);
  @$pb.TagNumber(16)
  set selfUpdate(AgentCommand_SelfUpdate value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasSelfUpdate() => $_has(15);
  @$pb.TagNumber(16)
  void clearSelfUpdate() => $_clearField(16);
  @$pb.TagNumber(16)
  AgentCommand_SelfUpdate ensureSelfUpdate() => $_ensure(15);

  /// What the hub's history has of this node's transcripts; the agent sends
  /// the rest.
  @$pb.TagNumber(17)
  AgentCommand_SyncHistory get syncHistory => $_getN(16);
  @$pb.TagNumber(17)
  set syncHistory(AgentCommand_SyncHistory value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasSyncHistory() => $_has(16);
  @$pb.TagNumber(17)
  void clearSyncHistory() => $_clearField(17);
  @$pb.TagNumber(17)
  AgentCommand_SyncHistory ensureSyncHistory() => $_ensure(16);

  /// The hub took a HistoryChunk up to offset; the next chunk starts there.
  @$pb.TagNumber(18)
  AgentCommand_HistoryAck get historyAck => $_getN(17);
  @$pb.TagNumber(18)
  set historyAck(AgentCommand_HistoryAck value) => $_setField(18, value);
  @$pb.TagNumber(18)
  $core.bool hasHistoryAck() => $_has(17);
  @$pb.TagNumber(18)
  void clearHistoryAck() => $_clearField(18);
  @$pb.TagNumber(18)
  AgentCommand_HistoryAck ensureHistoryAck() => $_ensure(17);

  /// Push a project folder to its repository on the hub, or pull it from
  /// there; answered with a SyncResult.
  @$pb.TagNumber(19)
  AgentCommand_SyncProject get syncProject => $_getN(18);
  @$pb.TagNumber(19)
  set syncProject(AgentCommand_SyncProject value) => $_setField(19, value);
  @$pb.TagNumber(19)
  $core.bool hasSyncProject() => $_has(18);
  @$pb.TagNumber(19)
  void clearSyncProject() => $_clearField(19);
  @$pb.TagNumber(19)
  AgentCommand_SyncProject ensureSyncProject() => $_ensure(18);

  /// Start, stop, pause, resume or restart a job; answered with a JobReport.
  @$pb.TagNumber(20)
  AgentCommand_JobCommand get job => $_getN(19);
  @$pb.TagNumber(20)
  set job(AgentCommand_JobCommand value) => $_setField(20, value);
  @$pb.TagNumber(20)
  $core.bool hasJob() => $_has(19);
  @$pb.TagNumber(20)
  void clearJob() => $_clearField(20);
  @$pb.TagNumber(20)
  AgentCommand_JobCommand ensureJob() => $_ensure(19);

  /// Run a short command and capture its output; answered with an ExecResult.
  @$pb.TagNumber(21)
  AgentCommand_Exec get exec => $_getN(20);
  @$pb.TagNumber(21)
  set exec(AgentCommand_Exec value) => $_setField(21, value);
  @$pb.TagNumber(21)
  $core.bool hasExec() => $_has(20);
  @$pb.TagNumber(21)
  void clearExec() => $_clearField(21);
  @$pb.TagNumber(21)
  AgentCommand_Exec ensureExec() => $_ensure(20);

  /// Read, write or edit one file; answered with a FileResult.
  @$pb.TagNumber(22)
  AgentCommand_FileOp get file => $_getN(21);
  @$pb.TagNumber(22)
  set file(AgentCommand_FileOp value) => $_setField(22, value);
  @$pb.TagNumber(22)
  $core.bool hasFile() => $_has(21);
  @$pb.TagNumber(22)
  void clearFile() => $_clearField(22);
  @$pb.TagNumber(22)
  AgentCommand_FileOp ensureFile() => $_ensure(21);

  /// Page or filter a job's log file; answered with a JobLogPage.
  @$pb.TagNumber(23)
  AgentCommand_JobLogQuery get logQuery => $_getN(22);
  @$pb.TagNumber(23)
  set logQuery(AgentCommand_JobLogQuery value) => $_setField(23, value);
  @$pb.TagNumber(23)
  $core.bool hasLogQuery() => $_has(22);
  @$pb.TagNumber(23)
  void clearLogQuery() => $_clearField(23);
  @$pb.TagNumber(23)
  AgentCommand_JobLogQuery ensureLogQuery() => $_ensure(22);
}

/// A folder on a node the hub keeps copies of. GET /api/v1/codebases.
class Codebase extends $pb.GeneratedMessage {
  factory Codebase({
    $core.String? id,
    $core.String? node,
    $core.String? path,
    $core.String? name,
    $core.String? gitRemote,
    $core.String? gitBranch,
    $core.String? gitHead,
    $fixnum.Int64? createdMs,
    $core.String? snapshot,
    $fixnum.Int64? snapshotMs,
    $core.int? files,
    $fixnum.Int64? bytes,
    $core.Iterable<EnvFile>? env,
    $core.String? error,
  }) {
    final result = Codebase._();
    if (id != null) result.id = id;
    if (node != null) result.node = node;
    if (path != null) result.path = path;
    if (name != null) result.name = name;
    if (gitRemote != null) result.gitRemote = gitRemote;
    if (gitBranch != null) result.gitBranch = gitBranch;
    if (gitHead != null) result.gitHead = gitHead;
    if (createdMs != null) result.createdMs = createdMs;
    if (snapshot != null) result.snapshot = snapshot;
    if (snapshotMs != null) result.snapshotMs = snapshotMs;
    if (files != null) result.files = files;
    if (bytes != null) result.bytes = bytes;
    if (env != null) result.env.addAll(env);
    if (error != null) result.error = error;
    return result;
  }

  Codebase._();

  factory Codebase.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Codebase()..mergeFromBuffer(data, registry);
  factory Codebase.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Codebase()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Codebase',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: Codebase.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'node')
    ..aOS(3, _omitFieldNames ? '' : 'path')
    ..aOS(4, _omitFieldNames ? '' : 'name')
    ..aOS(5, _omitFieldNames ? '' : 'gitRemote')
    ..aOS(6, _omitFieldNames ? '' : 'gitBranch')
    ..aOS(7, _omitFieldNames ? '' : 'gitHead')
    ..aInt64(8, _omitFieldNames ? '' : 'createdMs')
    ..aOS(9, _omitFieldNames ? '' : 'snapshot')
    ..aInt64(10, _omitFieldNames ? '' : 'snapshotMs')
    ..aI(11, _omitFieldNames ? '' : 'files')
    ..aInt64(12, _omitFieldNames ? '' : 'bytes')
    ..pPM<EnvFile>(13, _omitFieldNames ? '' : 'env',
        subBuilder: EnvFile.$_createMessage)
    ..aOS(14, _omitFieldNames ? '' : 'error')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Codebase clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Codebase copyWith(void Function(Codebase) updates) =>
      super.copyWith((message) => updates(message as Codebase)) as Codebase;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Codebase() / Codebase.new instead')
  static Codebase create() => Codebase._();
  static $pb.GeneratedMessage $_createMessage() => Codebase._();
  @$core.override
  Codebase createEmptyInstance() => Codebase._();
  @$core.pragma('dart2js:noInline')
  static Codebase getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Codebase>(Codebase.$_createMessage);
  static Codebase? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get node => $_getSZ(1);
  @$pb.TagNumber(2)
  set node($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNode() => $_has(1);
  @$pb.TagNumber(2)
  void clearNode() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get path => $_getSZ(2);
  @$pb.TagNumber(3)
  set path($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPath() => $_has(2);
  @$pb.TagNumber(3)
  void clearPath() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get name => $_getSZ(3);
  @$pb.TagNumber(4)
  set name($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasName() => $_has(3);
  @$pb.TagNumber(4)
  void clearName() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get gitRemote => $_getSZ(4);
  @$pb.TagNumber(5)
  set gitRemote($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasGitRemote() => $_has(4);
  @$pb.TagNumber(5)
  void clearGitRemote() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get gitBranch => $_getSZ(5);
  @$pb.TagNumber(6)
  set gitBranch($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasGitBranch() => $_has(5);
  @$pb.TagNumber(6)
  void clearGitBranch() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get gitHead => $_getSZ(6);
  @$pb.TagNumber(7)
  set gitHead($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasGitHead() => $_has(6);
  @$pb.TagNumber(7)
  void clearGitHead() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get createdMs => $_getI64(7);
  @$pb.TagNumber(8)
  set createdMs($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCreatedMs() => $_has(7);
  @$pb.TagNumber(8)
  void clearCreatedMs() => $_clearField(8);

  /// The latest snapshot.
  @$pb.TagNumber(9)
  $core.String get snapshot => $_getSZ(8);
  @$pb.TagNumber(9)
  set snapshot($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasSnapshot() => $_has(8);
  @$pb.TagNumber(9)
  void clearSnapshot() => $_clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get snapshotMs => $_getI64(9);
  @$pb.TagNumber(10)
  set snapshotMs($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasSnapshotMs() => $_has(9);
  @$pb.TagNumber(10)
  void clearSnapshotMs() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.int get files => $_getIZ(10);
  @$pb.TagNumber(11)
  set files($core.int value) => $_setSignedInt32(10, value);
  @$pb.TagNumber(11)
  $core.bool hasFiles() => $_has(10);
  @$pb.TagNumber(11)
  void clearFiles() => $_clearField(11);

  @$pb.TagNumber(12)
  $fixnum.Int64 get bytes => $_getI64(11);
  @$pb.TagNumber(12)
  set bytes($fixnum.Int64 value) => $_setInt64(11, value);
  @$pb.TagNumber(12)
  $core.bool hasBytes() => $_has(11);
  @$pb.TagNumber(12)
  void clearBytes() => $_clearField(12);

  /// .env files kept in the vault, by path in the codebase; values never
  /// leave the hub except to restore the codebase on the hub's machine.
  @$pb.TagNumber(13)
  $pb.PbList<EnvFile> get env => $_getList(12);

  /// Why the last snapshot failed, if it did.
  @$pb.TagNumber(14)
  $core.String get error => $_getSZ(13);
  @$pb.TagNumber(14)
  set error($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasError() => $_has(13);
  @$pb.TagNumber(14)
  void clearError() => $_clearField(14);
}

class CodebaseList extends $pb.GeneratedMessage {
  factory CodebaseList({
    $core.Iterable<Codebase>? codebases,
  }) {
    final result = CodebaseList._();
    if (codebases != null) result.codebases.addAll(codebases);
    return result;
  }

  CodebaseList._();

  factory CodebaseList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CodebaseList()..mergeFromBuffer(data, registry);
  factory CodebaseList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CodebaseList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CodebaseList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: CodebaseList.$_createMessage)
    ..pPM<Codebase>(1, _omitFieldNames ? '' : 'codebases',
        subBuilder: Codebase.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CodebaseList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CodebaseList copyWith(void Function(CodebaseList) updates) =>
      super.copyWith((message) => updates(message as CodebaseList))
          as CodebaseList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CodebaseList() / CodebaseList.new instead')
  static CodebaseList create() => CodebaseList._();
  static $pb.GeneratedMessage $_createMessage() => CodebaseList._();
  @$core.override
  CodebaseList createEmptyInstance() => CodebaseList._();
  @$core.pragma('dart2js:noInline')
  static CodebaseList getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CodebaseList>(
          CodebaseList.$_createMessage);
  static CodebaseList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Codebase> get codebases => $_getList(0);
}

class SnapshotFile extends $pb.GeneratedMessage {
  factory SnapshotFile({
    $core.String? path,
    $core.String? sha256,
    $fixnum.Int64? size,
    $core.bool? executable,
  }) {
    final result = SnapshotFile._();
    if (path != null) result.path = path;
    if (sha256 != null) result.sha256 = sha256;
    if (size != null) result.size = size;
    if (executable != null) result.executable = executable;
    return result;
  }

  SnapshotFile._();

  factory SnapshotFile.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SnapshotFile()..mergeFromBuffer(data, registry);
  factory SnapshotFile.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SnapshotFile()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SnapshotFile',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: SnapshotFile.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'path')
    ..aOS(2, _omitFieldNames ? '' : 'sha256')
    ..aInt64(3, _omitFieldNames ? '' : 'size')
    ..aOB(4, _omitFieldNames ? '' : 'executable')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SnapshotFile clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SnapshotFile copyWith(void Function(SnapshotFile) updates) =>
      super.copyWith((message) => updates(message as SnapshotFile))
          as SnapshotFile;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SnapshotFile() / SnapshotFile.new instead')
  static SnapshotFile create() => SnapshotFile._();
  static $pb.GeneratedMessage $_createMessage() => SnapshotFile._();
  @$core.override
  SnapshotFile createEmptyInstance() => SnapshotFile._();
  @$core.pragma('dart2js:noInline')
  static SnapshotFile getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SnapshotFile>(
          SnapshotFile.$_createMessage);
  static SnapshotFile? _defaultInstance;

  /// Relative to the codebase, with forward slashes.
  @$pb.TagNumber(1)
  $core.String get path => $_getSZ(0);
  @$pb.TagNumber(1)
  set path($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPath() => $_has(0);
  @$pb.TagNumber(1)
  void clearPath() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get sha256 => $_getSZ(1);
  @$pb.TagNumber(2)
  set sha256($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSha256() => $_has(1);
  @$pb.TagNumber(2)
  void clearSha256() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get size => $_getI64(2);
  @$pb.TagNumber(3)
  set size($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSize() => $_has(2);
  @$pb.TagNumber(3)
  void clearSize() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get executable => $_getBF(3);
  @$pb.TagNumber(4)
  set executable($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasExecutable() => $_has(3);
  @$pb.TagNumber(4)
  void clearExecutable() => $_clearField(4);
}

/// POST /api/v1/codebases/{id}/manifest answers with the hashes the hub
/// lacks; the agent uploads those (PUT /api/v1/blobs/{sha}) and posts the
/// same manifest to /snapshots to record it.
class SnapshotManifest extends $pb.GeneratedMessage {
  factory SnapshotManifest({
    $core.String? session,
    $core.Iterable<SnapshotFile>? files,
    $core.Iterable<$core.String>? skipped,
    $core.String? gitRemote,
    $core.String? gitBranch,
    $core.String? gitHead,
  }) {
    final result = SnapshotManifest._();
    if (session != null) result.session = session;
    if (files != null) result.files.addAll(files);
    if (skipped != null) result.skipped.addAll(skipped);
    if (gitRemote != null) result.gitRemote = gitRemote;
    if (gitBranch != null) result.gitBranch = gitBranch;
    if (gitHead != null) result.gitHead = gitHead;
    return result;
  }

  SnapshotManifest._();

  factory SnapshotManifest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SnapshotManifest()..mergeFromBuffer(data, registry);
  factory SnapshotManifest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SnapshotManifest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SnapshotManifest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: SnapshotManifest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..pPM<SnapshotFile>(2, _omitFieldNames ? '' : 'files',
        subBuilder: SnapshotFile.$_createMessage)
    ..pPS(3, _omitFieldNames ? '' : 'skipped')
    ..aOS(4, _omitFieldNames ? '' : 'gitRemote')
    ..aOS(5, _omitFieldNames ? '' : 'gitBranch')
    ..aOS(6, _omitFieldNames ? '' : 'gitHead')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SnapshotManifest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SnapshotManifest copyWith(void Function(SnapshotManifest) updates) =>
      super.copyWith((message) => updates(message as SnapshotManifest))
          as SnapshotManifest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SnapshotManifest() / SnapshotManifest.new instead')
  static SnapshotManifest create() => SnapshotManifest._();
  static $pb.GeneratedMessage $_createMessage() => SnapshotManifest._();
  @$core.override
  SnapshotManifest createEmptyInstance() => SnapshotManifest._();
  @$core.pragma('dart2js:noInline')
  static SnapshotManifest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SnapshotManifest>(
          SnapshotManifest.$_createMessage);
  static SnapshotManifest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<SnapshotFile> get files => $_getList(1);

  /// Too big to copy, or unreadable.
  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get skipped => $_getList(2);

  @$pb.TagNumber(4)
  $core.String get gitRemote => $_getSZ(3);
  @$pb.TagNumber(4)
  set gitRemote($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasGitRemote() => $_has(3);
  @$pb.TagNumber(4)
  void clearGitRemote() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get gitBranch => $_getSZ(4);
  @$pb.TagNumber(5)
  set gitBranch($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasGitBranch() => $_has(4);
  @$pb.TagNumber(5)
  void clearGitBranch() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get gitHead => $_getSZ(5);
  @$pb.TagNumber(6)
  set gitHead($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasGitHead() => $_has(5);
  @$pb.TagNumber(6)
  void clearGitHead() => $_clearField(6);
}

class MissingBlobs extends $pb.GeneratedMessage {
  factory MissingBlobs({
    $core.Iterable<$core.String>? sha256,
  }) {
    final result = MissingBlobs._();
    if (sha256 != null) result.sha256.addAll(sha256);
    return result;
  }

  MissingBlobs._();

  factory MissingBlobs.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MissingBlobs()..mergeFromBuffer(data, registry);
  factory MissingBlobs.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MissingBlobs()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MissingBlobs',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: MissingBlobs.$_createMessage)
    ..pPS(1, _omitFieldNames ? '' : 'sha256')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MissingBlobs clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MissingBlobs copyWith(void Function(MissingBlobs) updates) =>
      super.copyWith((message) => updates(message as MissingBlobs))
          as MissingBlobs;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MissingBlobs() / MissingBlobs.new instead')
  static MissingBlobs create() => MissingBlobs._();
  static $pb.GeneratedMessage $_createMessage() => MissingBlobs._();
  @$core.override
  MissingBlobs createEmptyInstance() => MissingBlobs._();
  @$core.pragma('dart2js:noInline')
  static MissingBlobs getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MissingBlobs>(
          MissingBlobs.$_createMessage);
  static MissingBlobs? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$core.String> get sha256 => $_getList(0);
}

class Snapshot extends $pb.GeneratedMessage {
  factory Snapshot({
    $core.String? id,
    $core.String? codebase,
    $core.String? session,
    $core.String? parent,
    $fixnum.Int64? createdMs,
    $core.int? files,
    $fixnum.Int64? bytes,
    $core.String? gitHead,
    $core.int? skipped,
    $core.String? manifestSha256,
  }) {
    final result = Snapshot._();
    if (id != null) result.id = id;
    if (codebase != null) result.codebase = codebase;
    if (session != null) result.session = session;
    if (parent != null) result.parent = parent;
    if (createdMs != null) result.createdMs = createdMs;
    if (files != null) result.files = files;
    if (bytes != null) result.bytes = bytes;
    if (gitHead != null) result.gitHead = gitHead;
    if (skipped != null) result.skipped = skipped;
    if (manifestSha256 != null) result.manifestSha256 = manifestSha256;
    return result;
  }

  Snapshot._();

  factory Snapshot.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Snapshot()..mergeFromBuffer(data, registry);
  factory Snapshot.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Snapshot()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Snapshot',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: Snapshot.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'codebase')
    ..aOS(3, _omitFieldNames ? '' : 'session')
    ..aOS(4, _omitFieldNames ? '' : 'parent')
    ..aInt64(5, _omitFieldNames ? '' : 'createdMs')
    ..aI(6, _omitFieldNames ? '' : 'files')
    ..aInt64(7, _omitFieldNames ? '' : 'bytes')
    ..aOS(8, _omitFieldNames ? '' : 'gitHead')
    ..aI(9, _omitFieldNames ? '' : 'skipped')
    ..aOS(10, _omitFieldNames ? '' : 'manifestSha256')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Snapshot clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Snapshot copyWith(void Function(Snapshot) updates) =>
      super.copyWith((message) => updates(message as Snapshot)) as Snapshot;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Snapshot() / Snapshot.new instead')
  static Snapshot create() => Snapshot._();
  static $pb.GeneratedMessage $_createMessage() => Snapshot._();
  @$core.override
  Snapshot createEmptyInstance() => Snapshot._();
  @$core.pragma('dart2js:noInline')
  static Snapshot getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Snapshot>(Snapshot.$_createMessage);
  static Snapshot? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get codebase => $_getSZ(1);
  @$pb.TagNumber(2)
  set codebase($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCodebase() => $_has(1);
  @$pb.TagNumber(2)
  void clearCodebase() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get session => $_getSZ(2);
  @$pb.TagNumber(3)
  set session($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSession() => $_has(2);
  @$pb.TagNumber(3)
  void clearSession() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get parent => $_getSZ(3);
  @$pb.TagNumber(4)
  set parent($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasParent() => $_has(3);
  @$pb.TagNumber(4)
  void clearParent() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get createdMs => $_getI64(4);
  @$pb.TagNumber(5)
  set createdMs($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCreatedMs() => $_has(4);
  @$pb.TagNumber(5)
  void clearCreatedMs() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get files => $_getIZ(5);
  @$pb.TagNumber(6)
  set files($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasFiles() => $_has(5);
  @$pb.TagNumber(6)
  void clearFiles() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get bytes => $_getI64(6);
  @$pb.TagNumber(7)
  set bytes($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasBytes() => $_has(6);
  @$pb.TagNumber(7)
  void clearBytes() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get gitHead => $_getSZ(7);
  @$pb.TagNumber(8)
  set gitHead($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasGitHead() => $_has(7);
  @$pb.TagNumber(8)
  void clearGitHead() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get skipped => $_getIZ(8);
  @$pb.TagNumber(9)
  set skipped($core.int value) => $_setSignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasSkipped() => $_has(8);
  @$pb.TagNumber(9)
  void clearSkipped() => $_clearField(9);

  /// The manifest, stored as a blob.
  @$pb.TagNumber(10)
  $core.String get manifestSha256 => $_getSZ(9);
  @$pb.TagNumber(10)
  set manifestSha256($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasManifestSha256() => $_has(9);
  @$pb.TagNumber(10)
  void clearManifestSha256() => $_clearField(10);
}

class SnapshotList extends $pb.GeneratedMessage {
  factory SnapshotList({
    $core.Iterable<Snapshot>? snapshots,
  }) {
    final result = SnapshotList._();
    if (snapshots != null) result.snapshots.addAll(snapshots);
    return result;
  }

  SnapshotList._();

  factory SnapshotList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SnapshotList()..mergeFromBuffer(data, registry);
  factory SnapshotList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SnapshotList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SnapshotList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: SnapshotList.$_createMessage)
    ..pPM<Snapshot>(1, _omitFieldNames ? '' : 'snapshots',
        subBuilder: Snapshot.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SnapshotList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SnapshotList copyWith(void Function(SnapshotList) updates) =>
      super.copyWith((message) => updates(message as SnapshotList))
          as SnapshotList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SnapshotList() / SnapshotList.new instead')
  static SnapshotList create() => SnapshotList._();
  static $pb.GeneratedMessage $_createMessage() => SnapshotList._();
  @$core.override
  SnapshotList createEmptyInstance() => SnapshotList._();
  @$core.pragma('dart2js:noInline')
  static SnapshotList getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SnapshotList>(
          SnapshotList.$_createMessage);
  static SnapshotList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Snapshot> get snapshots => $_getList(0);
}

class EnvKey extends $pb.GeneratedMessage {
  factory EnvKey({
    $core.String? name,
    $core.String? fingerprint,
  }) {
    final result = EnvKey._();
    if (name != null) result.name = name;
    if (fingerprint != null) result.fingerprint = fingerprint;
    return result;
  }

  EnvKey._();

  factory EnvKey.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EnvKey()..mergeFromBuffer(data, registry);
  factory EnvKey.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EnvKey()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EnvKey',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: EnvKey.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'fingerprint')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EnvKey clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EnvKey copyWith(void Function(EnvKey) updates) =>
      super.copyWith((message) => updates(message as EnvKey)) as EnvKey;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use EnvKey() / EnvKey.new instead')
  static EnvKey create() => EnvKey._();
  static $pb.GeneratedMessage $_createMessage() => EnvKey._();
  @$core.override
  EnvKey createEmptyInstance() => EnvKey._();
  @$core.pragma('dart2js:noInline')
  static EnvKey getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EnvKey>(EnvKey.$_createMessage);
  static EnvKey? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  /// A short keyed hash of the value, so changes show without the value.
  @$pb.TagNumber(2)
  $core.String get fingerprint => $_getSZ(1);
  @$pb.TagNumber(2)
  set fingerprint($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFingerprint() => $_has(1);
  @$pb.TagNumber(2)
  void clearFingerprint() => $_clearField(2);
}

class EnvFile extends $pb.GeneratedMessage {
  factory EnvFile({
    $core.String? path,
    $core.Iterable<EnvKey>? keys,
    $fixnum.Int64? updatedMs,
    $core.String? content,
  }) {
    final result = EnvFile._();
    if (path != null) result.path = path;
    if (keys != null) result.keys.addAll(keys);
    if (updatedMs != null) result.updatedMs = updatedMs;
    if (content != null) result.content = content;
    return result;
  }

  EnvFile._();

  factory EnvFile.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EnvFile()..mergeFromBuffer(data, registry);
  factory EnvFile.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EnvFile()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EnvFile',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: EnvFile.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'path')
    ..pPM<EnvKey>(2, _omitFieldNames ? '' : 'keys',
        subBuilder: EnvKey.$_createMessage)
    ..aInt64(3, _omitFieldNames ? '' : 'updatedMs')
    ..aOS(4, _omitFieldNames ? '' : 'content')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EnvFile clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EnvFile copyWith(void Function(EnvFile) updates) =>
      super.copyWith((message) => updates(message as EnvFile)) as EnvFile;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use EnvFile() / EnvFile.new instead')
  static EnvFile create() => EnvFile._();
  static $pb.GeneratedMessage $_createMessage() => EnvFile._();
  @$core.override
  EnvFile createEmptyInstance() => EnvFile._();
  @$core.pragma('dart2js:noInline')
  static EnvFile getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EnvFile>(EnvFile.$_createMessage);
  static EnvFile? _defaultInstance;

  /// Relative to the codebase, e.g. "server/.env".
  @$pb.TagNumber(1)
  $core.String get path => $_getSZ(0);
  @$pb.TagNumber(1)
  set path($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPath() => $_has(0);
  @$pb.TagNumber(1)
  void clearPath() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<EnvKey> get keys => $_getList(1);

  @$pb.TagNumber(3)
  $fixnum.Int64 get updatedMs => $_getI64(2);
  @$pb.TagNumber(3)
  set updatedMs($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUpdatedMs() => $_has(2);
  @$pb.TagNumber(3)
  void clearUpdatedMs() => $_clearField(3);

  /// Only between agent and hub: the file as written, for the vault or to
  /// restore it. Never in API responses to apps.
  @$pb.TagNumber(4)
  $core.String get content => $_getSZ(3);
  @$pb.TagNumber(4)
  set content($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasContent() => $_has(3);
  @$pb.TagNumber(4)
  void clearContent() => $_clearField(4);
}

/// PUT /api/v1/codebases/{id}/env (an agent storing), and what the hub's own
/// agent gets back when restoring.
class EnvFiles extends $pb.GeneratedMessage {
  factory EnvFiles({
    $core.Iterable<EnvFile>? files,
  }) {
    final result = EnvFiles._();
    if (files != null) result.files.addAll(files);
    return result;
  }

  EnvFiles._();

  factory EnvFiles.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EnvFiles()..mergeFromBuffer(data, registry);
  factory EnvFiles.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EnvFiles()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EnvFiles',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: EnvFiles.$_createMessage)
    ..pPM<EnvFile>(1, _omitFieldNames ? '' : 'files',
        subBuilder: EnvFile.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EnvFiles clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EnvFiles copyWith(void Function(EnvFiles) updates) =>
      super.copyWith((message) => updates(message as EnvFiles)) as EnvFiles;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use EnvFiles() / EnvFiles.new instead')
  static EnvFiles create() => EnvFiles._();
  static $pb.GeneratedMessage $_createMessage() => EnvFiles._();
  @$core.override
  EnvFiles createEmptyInstance() => EnvFiles._();
  @$core.pragma('dart2js:noInline')
  static EnvFiles getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EnvFiles>(EnvFiles.$_createMessage);
  static EnvFiles? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<EnvFile> get files => $_getList(0);
}

/// Codebases an agent found under its workspace roots:
/// POST /api/v1/codebases/found.
class FoundCodebases extends $pb.GeneratedMessage {
  factory FoundCodebases({
    $core.String? node,
    $core.Iterable<Codebase>? codebases,
  }) {
    final result = FoundCodebases._();
    if (node != null) result.node = node;
    if (codebases != null) result.codebases.addAll(codebases);
    return result;
  }

  FoundCodebases._();

  factory FoundCodebases.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FoundCodebases()..mergeFromBuffer(data, registry);
  factory FoundCodebases.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FoundCodebases()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FoundCodebases',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: FoundCodebases.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'node')
    ..pPM<Codebase>(2, _omitFieldNames ? '' : 'codebases',
        subBuilder: Codebase.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FoundCodebases clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FoundCodebases copyWith(void Function(FoundCodebases) updates) =>
      super.copyWith((message) => updates(message as FoundCodebases))
          as FoundCodebases;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use FoundCodebases() / FoundCodebases.new instead')
  static FoundCodebases create() => FoundCodebases._();
  static $pb.GeneratedMessage $_createMessage() => FoundCodebases._();
  @$core.override
  FoundCodebases createEmptyInstance() => FoundCodebases._();
  @$core.pragma('dart2js:noInline')
  static FoundCodebases getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<FoundCodebases>(
          FoundCodebases.$_createMessage);
  static FoundCodebases? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get node => $_getSZ(0);
  @$pb.TagNumber(1)
  set node($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNode() => $_has(0);
  @$pb.TagNumber(1)
  void clearNode() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<Codebase> get codebases => $_getList(1);
}

/// An app or agent that paired with its own token. Revoking deletes it.
class Device extends $pb.GeneratedMessage {
  factory Device({
    $core.String? id,
    $core.String? kind,
    $core.String? name,
    $core.String? platform,
    $fixnum.Int64? createdMs,
    $fixnum.Int64? lastSeenMs,
    $core.String? user,
  }) {
    final result = Device._();
    if (id != null) result.id = id;
    if (kind != null) result.kind = kind;
    if (name != null) result.name = name;
    if (platform != null) result.platform = platform;
    if (createdMs != null) result.createdMs = createdMs;
    if (lastSeenMs != null) result.lastSeenMs = lastSeenMs;
    if (user != null) result.user = user;
    return result;
  }

  Device._();

  factory Device.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Device()..mergeFromBuffer(data, registry);
  factory Device.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Device()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Device',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: Device.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'kind')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOS(4, _omitFieldNames ? '' : 'platform')
    ..aInt64(5, _omitFieldNames ? '' : 'createdMs')
    ..aInt64(6, _omitFieldNames ? '' : 'lastSeenMs')
    ..aOS(7, _omitFieldNames ? '' : 'user')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Device clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Device copyWith(void Function(Device) updates) =>
      super.copyWith((message) => updates(message as Device)) as Device;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Device() / Device.new instead')
  static Device create() => Device._();
  static $pb.GeneratedMessage $_createMessage() => Device._();
  @$core.override
  Device createEmptyInstance() => Device._();
  @$core.pragma('dart2js:noInline')
  static Device getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Device>(Device.$_createMessage);
  static Device? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  /// "client" (an app or tetherctl) or "node" (an agent).
  @$pb.TagNumber(2)
  $core.String get kind => $_getSZ(1);
  @$pb.TagNumber(2)
  set kind($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearKind() => $_clearField(2);

  /// For a node, the node name its token is bound to.
  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get platform => $_getSZ(3);
  @$pb.TagNumber(4)
  set platform($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPlatform() => $_has(3);
  @$pb.TagNumber(4)
  void clearPlatform() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get createdMs => $_getI64(4);
  @$pb.TagNumber(5)
  set createdMs($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCreatedMs() => $_has(4);
  @$pb.TagNumber(5)
  void clearCreatedMs() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get lastSeenMs => $_getI64(5);
  @$pb.TagNumber(6)
  set lastSeenMs($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasLastSeenMs() => $_has(5);
  @$pb.TagNumber(6)
  void clearLastSeenMs() => $_clearField(6);

  /// The user it belongs to.
  @$pb.TagNumber(7)
  $core.String get user => $_getSZ(6);
  @$pb.TagNumber(7)
  set user($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasUser() => $_has(6);
  @$pb.TagNumber(7)
  void clearUser() => $_clearField(7);
}

class DeviceList extends $pb.GeneratedMessage {
  factory DeviceList({
    $core.Iterable<Device>? devices,
  }) {
    final result = DeviceList._();
    if (devices != null) result.devices.addAll(devices);
    return result;
  }

  DeviceList._();

  factory DeviceList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceList()..mergeFromBuffer(data, registry);
  factory DeviceList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      DeviceList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: DeviceList.$_createMessage)
    ..pPM<Device>(1, _omitFieldNames ? '' : 'devices',
        subBuilder: Device.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceList copyWith(void Function(DeviceList) updates) =>
      super.copyWith((message) => updates(message as DeviceList)) as DeviceList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use DeviceList() / DeviceList.new instead')
  static DeviceList create() => DeviceList._();
  static $pb.GeneratedMessage $_createMessage() => DeviceList._();
  @$core.override
  DeviceList createEmptyInstance() => DeviceList._();
  @$core.pragma('dart2js:noInline')
  static DeviceList getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeviceList>(DeviceList.$_createMessage);
  static DeviceList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Device> get devices => $_getList(0);
}

/// A one-time code another device can pair with until expires_ms.
class PairingCode extends $pb.GeneratedMessage {
  factory PairingCode({
    $core.String? code,
    $fixnum.Int64? expiresMs,
    $core.String? certFingerprint,
  }) {
    final result = PairingCode._();
    if (code != null) result.code = code;
    if (expiresMs != null) result.expiresMs = expiresMs;
    if (certFingerprint != null) result.certFingerprint = certFingerprint;
    return result;
  }

  PairingCode._();

  factory PairingCode.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PairingCode()..mergeFromBuffer(data, registry);
  factory PairingCode.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PairingCode()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PairingCode',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: PairingCode.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'code')
    ..aInt64(2, _omitFieldNames ? '' : 'expiresMs')
    ..aOS(3, _omitFieldNames ? '' : 'certFingerprint')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PairingCode clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PairingCode copyWith(void Function(PairingCode) updates) =>
      super.copyWith((message) => updates(message as PairingCode))
          as PairingCode;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PairingCode() / PairingCode.new instead')
  static PairingCode create() => PairingCode._();
  static $pb.GeneratedMessage $_createMessage() => PairingCode._();
  @$core.override
  PairingCode createEmptyInstance() => PairingCode._();
  @$core.pragma('dart2js:noInline')
  static PairingCode getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PairingCode>(
          PairingCode.$_createMessage);
  static PairingCode? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get code => $_getSZ(0);
  @$pb.TagNumber(1)
  set code($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearCode() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get expiresMs => $_getI64(1);
  @$pb.TagNumber(2)
  set expiresMs($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasExpiresMs() => $_has(1);
  @$pb.TagNumber(2)
  void clearExpiresMs() => $_clearField(2);

  /// SHA-256 of the hub's TLS certificate (hex), when it serves its own
  /// self-signed one; clients pin it.
  @$pb.TagNumber(3)
  $core.String get certFingerprint => $_getSZ(2);
  @$pb.TagNumber(3)
  set certFingerprint($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCertFingerprint() => $_has(2);
  @$pb.TagNumber(3)
  void clearCertFingerprint() => $_clearField(3);
}

class PairRequest extends $pb.GeneratedMessage {
  factory PairRequest({
    $core.String? code,
    $core.String? kind,
    $core.String? name,
    $core.String? platform,
    $core.String? userName,
  }) {
    final result = PairRequest._();
    if (code != null) result.code = code;
    if (kind != null) result.kind = kind;
    if (name != null) result.name = name;
    if (platform != null) result.platform = platform;
    if (userName != null) result.userName = userName;
    return result;
  }

  PairRequest._();

  factory PairRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PairRequest()..mergeFromBuffer(data, registry);
  factory PairRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PairRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PairRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: PairRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'code')
    ..aOS(2, _omitFieldNames ? '' : 'kind')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOS(4, _omitFieldNames ? '' : 'platform')
    ..aOS(5, _omitFieldNames ? '' : 'userName')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PairRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PairRequest copyWith(void Function(PairRequest) updates) =>
      super.copyWith((message) => updates(message as PairRequest))
          as PairRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PairRequest() / PairRequest.new instead')
  static PairRequest create() => PairRequest._();
  static $pb.GeneratedMessage $_createMessage() => PairRequest._();
  @$core.override
  PairRequest createEmptyInstance() => PairRequest._();
  @$core.pragma('dart2js:noInline')
  static PairRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<PairRequest>(
          PairRequest.$_createMessage);
  static PairRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get code => $_getSZ(0);
  @$pb.TagNumber(1)
  set code($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearCode() => $_clearField(1);

  /// "client" or "node".
  @$pb.TagNumber(2)
  $core.String get kind => $_getSZ(1);
  @$pb.TagNumber(2)
  set kind($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearKind() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get platform => $_getSZ(3);
  @$pb.TagNumber(4)
  set platform($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPlatform() => $_has(3);
  @$pb.TagNumber(4)
  void clearPlatform() => $_clearField(4);

  /// With an invite code: the name of the person joining.
  @$pb.TagNumber(5)
  $core.String get userName => $_getSZ(4);
  @$pb.TagNumber(5)
  set userName($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasUserName() => $_has(4);
  @$pb.TagNumber(5)
  void clearUserName() => $_clearField(5);
}

class PairResult extends $pb.GeneratedMessage {
  factory PairResult({
    Device? device,
    $core.String? token,
    User? user,
  }) {
    final result = PairResult._();
    if (device != null) result.device = device;
    if (token != null) result.token = token;
    if (user != null) result.user = user;
    return result;
  }

  PairResult._();

  factory PairResult.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PairResult()..mergeFromBuffer(data, registry);
  factory PairResult.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PairResult()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PairResult',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: PairResult.$_createMessage)
    ..aOM<Device>(1, _omitFieldNames ? '' : 'device',
        subBuilder: Device.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'token')
    ..aOM<User>(3, _omitFieldNames ? '' : 'user',
        subBuilder: User.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PairResult clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PairResult copyWith(void Function(PairResult) updates) =>
      super.copyWith((message) => updates(message as PairResult)) as PairResult;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PairResult() / PairResult.new instead')
  static PairResult create() => PairResult._();
  static $pb.GeneratedMessage $_createMessage() => PairResult._();
  @$core.override
  PairResult createEmptyInstance() => PairResult._();
  @$core.pragma('dart2js:noInline')
  static PairResult getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PairResult>(PairResult.$_createMessage);
  static PairResult? _defaultInstance;

  @$pb.TagNumber(1)
  Device get device => $_getN(0);
  @$pb.TagNumber(1)
  set device(Device value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDevice() => $_has(0);
  @$pb.TagNumber(1)
  void clearDevice() => $_clearField(1);
  @$pb.TagNumber(1)
  Device ensureDevice() => $_ensure(0);

  /// Shown once; the hub keeps only its hash.
  @$pb.TagNumber(2)
  $core.String get token => $_getSZ(1);
  @$pb.TagNumber(2)
  set token($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearToken() => $_clearField(2);

  /// Who the device belongs to; a new user when the code was an invite.
  @$pb.TagNumber(3)
  User get user => $_getN(2);
  @$pb.TagNumber(3)
  set user(User value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasUser() => $_has(2);
  @$pb.TagNumber(3)
  void clearUser() => $_clearField(3);
  @$pb.TagNumber(3)
  User ensureUser() => $_ensure(2);
}

/// App settings every connected app shares. PUT /api/v1/preferences.
class Preferences extends $pb.GeneratedMessage {
  factory Preferences({
    $core.String? themeMode,
    $core.String? palette,
    $core.int? accent,
  }) {
    final result = Preferences._();
    if (themeMode != null) result.themeMode = themeMode;
    if (palette != null) result.palette = palette;
    if (accent != null) result.accent = accent;
    return result;
  }

  Preferences._();

  factory Preferences.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Preferences()..mergeFromBuffer(data, registry);
  factory Preferences.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Preferences()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Preferences',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: Preferences.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'themeMode')
    ..aOS(2, _omitFieldNames ? '' : 'palette')
    ..aI(3, _omitFieldNames ? '' : 'accent', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Preferences clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Preferences copyWith(void Function(Preferences) updates) =>
      super.copyWith((message) => updates(message as Preferences))
          as Preferences;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Preferences() / Preferences.new instead')
  static Preferences create() => Preferences._();
  static $pb.GeneratedMessage $_createMessage() => Preferences._();
  @$core.override
  Preferences createEmptyInstance() => Preferences._();
  @$core.pragma('dart2js:noInline')
  static Preferences getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Preferences>(
          Preferences.$_createMessage);
  static Preferences? _defaultInstance;

  /// "system", "light" or "dark".
  @$pb.TagNumber(1)
  $core.String get themeMode => $_getSZ(0);
  @$pb.TagNumber(1)
  set themeMode($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasThemeMode() => $_has(0);
  @$pb.TagNumber(1)
  void clearThemeMode() => $_clearField(1);

  /// A palette id, e.g. "claude" or "ocean".
  @$pb.TagNumber(2)
  $core.String get palette => $_getSZ(1);
  @$pb.TagNumber(2)
  set palette($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPalette() => $_has(1);
  @$pb.TagNumber(2)
  void clearPalette() => $_clearField(2);

  /// ARGB accent; unset keeps the palette's own.
  @$pb.TagNumber(3)
  $core.int get accent => $_getIZ(2);
  @$pb.TagNumber(3)
  set accent($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAccent() => $_has(2);
  @$pb.TagNumber(3)
  void clearAccent() => $_clearField(3);
}

/// A machine in the hub's device registry: every Tether node, and the other
/// machines of the hub's last background `tailscale status` read, with what
/// of Tether runs there. GET /api/v1/tailnet.
class TailnetDevice extends $pb.GeneratedMessage {
  factory TailnetDevice({
    $core.String? name,
    $core.String? hostname,
    $core.String? os,
    $core.bool? online,
    $core.Iterable<$core.String>? ips,
    $core.bool? self,
    $core.String? node,
    $core.Iterable<$core.String>? clients,
    $fixnum.Int64? lastSeenMs,
    NodeState? state,
  }) {
    final result = TailnetDevice._();
    if (name != null) result.name = name;
    if (hostname != null) result.hostname = hostname;
    if (os != null) result.os = os;
    if (online != null) result.online = online;
    if (ips != null) result.ips.addAll(ips);
    if (self != null) result.self = self;
    if (node != null) result.node = node;
    if (clients != null) result.clients.addAll(clients);
    if (lastSeenMs != null) result.lastSeenMs = lastSeenMs;
    if (state != null) result.state = state;
    return result;
  }

  TailnetDevice._();

  factory TailnetDevice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TailnetDevice()..mergeFromBuffer(data, registry);
  factory TailnetDevice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TailnetDevice()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TailnetDevice',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: TailnetDevice.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'hostname')
    ..aOS(3, _omitFieldNames ? '' : 'os')
    ..aOB(4, _omitFieldNames ? '' : 'online')
    ..pPS(5, _omitFieldNames ? '' : 'ips')
    ..aOB(6, _omitFieldNames ? '' : 'self')
    ..aOS(7, _omitFieldNames ? '' : 'node')
    ..pPS(8, _omitFieldNames ? '' : 'clients')
    ..aInt64(9, _omitFieldNames ? '' : 'lastSeenMs')
    ..aE<NodeState>(10, _omitFieldNames ? '' : 'state',
        enumValues: NodeState.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TailnetDevice clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TailnetDevice copyWith(void Function(TailnetDevice) updates) =>
      super.copyWith((message) => updates(message as TailnetDevice))
          as TailnetDevice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TailnetDevice() / TailnetDevice.new instead')
  static TailnetDevice create() => TailnetDevice._();
  static $pb.GeneratedMessage $_createMessage() => TailnetDevice._();
  @$core.override
  TailnetDevice createEmptyInstance() => TailnetDevice._();
  @$core.pragma('dart2js:noInline')
  static TailnetDevice getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TailnetDevice>(
          TailnetDevice.$_createMessage);
  static TailnetDevice? _defaultInstance;

  /// The tailnet machine name (first label of its MagicDNS name).
  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get hostname => $_getSZ(1);
  @$pb.TagNumber(2)
  set hostname($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasHostname() => $_has(1);
  @$pb.TagNumber(2)
  void clearHostname() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get os => $_getSZ(2);
  @$pb.TagNumber(3)
  set os($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOs() => $_has(2);
  @$pb.TagNumber(3)
  void clearOs() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get online => $_getBF(3);
  @$pb.TagNumber(4)
  set online($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasOnline() => $_has(3);
  @$pb.TagNumber(4)
  void clearOnline() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<$core.String> get ips => $_getList(4);

  /// The hub's own machine.
  @$pb.TagNumber(6)
  $core.bool get self => $_getBF(5);
  @$pb.TagNumber(6)
  set self($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSelf() => $_has(5);
  @$pb.TagNumber(6)
  void clearSelf() => $_clearField(6);

  /// The Tether node connected from this machine, if any.
  @$pb.TagNumber(7)
  $core.String get node => $_getSZ(6);
  @$pb.TagNumber(7)
  set node($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasNode() => $_has(6);
  @$pb.TagNumber(7)
  void clearNode() => $_clearField(7);

  /// Names of apps connected from this machine.
  @$pb.TagNumber(8)
  $pb.PbList<$core.String> get clients => $_getList(7);

  /// For a machine with a node, from its heartbeats; otherwise Tailscale's.
  @$pb.TagNumber(9)
  $fixnum.Int64 get lastSeenMs => $_getI64(8);
  @$pb.TagNumber(9)
  set lastSeenMs($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasLastSeenMs() => $_has(8);
  @$pb.TagNumber(9)
  void clearLastSeenMs() => $_clearField(9);

  @$pb.TagNumber(10)
  NodeState get state => $_getN(9);
  @$pb.TagNumber(10)
  set state(NodeState value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasState() => $_has(9);
  @$pb.TagNumber(10)
  void clearState() => $_clearField(10);
}

class Tailnet extends $pb.GeneratedMessage {
  factory Tailnet({
    $core.Iterable<TailnetDevice>? devices,
    $core.String? error,
  }) {
    final result = Tailnet._();
    if (devices != null) result.devices.addAll(devices);
    if (error != null) result.error = error;
    return result;
  }

  Tailnet._();

  factory Tailnet.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Tailnet()..mergeFromBuffer(data, registry);
  factory Tailnet.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Tailnet()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Tailnet',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: Tailnet.$_createMessage)
    ..pPM<TailnetDevice>(1, _omitFieldNames ? '' : 'devices',
        subBuilder: TailnetDevice.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'error')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Tailnet clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Tailnet copyWith(void Function(Tailnet) updates) =>
      super.copyWith((message) => updates(message as Tailnet)) as Tailnet;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Tailnet() / Tailnet.new instead')
  static Tailnet create() => Tailnet._();
  static $pb.GeneratedMessage $_createMessage() => Tailnet._();
  @$core.override
  Tailnet createEmptyInstance() => Tailnet._();
  @$core.pragma('dart2js:noInline')
  static Tailnet getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Tailnet>(Tailnet.$_createMessage);
  static Tailnet? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<TailnetDevice> get devices => $_getList(0);

  /// Set when the last `tailscale status` read failed (no Tailscale on the
  /// hub); the nodes are listed anyway.
  @$pb.TagNumber(2)
  $core.String get error => $_getSZ(1);
  @$pb.TagNumber(2)
  set error($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasError() => $_has(1);
  @$pb.TagNumber(2)
  void clearError() => $_clearField(2);
}

/// A fork, branch, merge or abandon, as the hub recorded it. GET
/// /api/v1/sessions/{id}/lineage returns the events a session is part of.
class LineageEvent extends $pb.GeneratedMessage {
  factory LineageEvent({
    $fixnum.Int64? id,
    $core.String? session,
    $core.String? parent,
    $core.String? kind,
    $core.String? forkPoint,
    $core.String? by,
    $fixnum.Int64? atMs,
    $core.String? detail,
  }) {
    final result = LineageEvent._();
    if (id != null) result.id = id;
    if (session != null) result.session = session;
    if (parent != null) result.parent = parent;
    if (kind != null) result.kind = kind;
    if (forkPoint != null) result.forkPoint = forkPoint;
    if (by != null) result.by = by;
    if (atMs != null) result.atMs = atMs;
    if (detail != null) result.detail = detail;
    return result;
  }

  LineageEvent._();

  factory LineageEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LineageEvent()..mergeFromBuffer(data, registry);
  factory LineageEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LineageEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LineageEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: LineageEvent.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'session')
    ..aOS(3, _omitFieldNames ? '' : 'parent')
    ..aOS(4, _omitFieldNames ? '' : 'kind')
    ..aOS(5, _omitFieldNames ? '' : 'forkPoint')
    ..aOS(6, _omitFieldNames ? '' : 'by')
    ..aInt64(7, _omitFieldNames ? '' : 'atMs')
    ..aOS(8, _omitFieldNames ? '' : 'detail')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LineageEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LineageEvent copyWith(void Function(LineageEvent) updates) =>
      super.copyWith((message) => updates(message as LineageEvent))
          as LineageEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LineageEvent() / LineageEvent.new instead')
  static LineageEvent create() => LineageEvent._();
  static $pb.GeneratedMessage $_createMessage() => LineageEvent._();
  @$core.override
  LineageEvent createEmptyInstance() => LineageEvent._();
  @$core.pragma('dart2js:noInline')
  static LineageEvent getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LineageEvent>(
          LineageEvent.$_createMessage);
  static LineageEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get id => $_getI64(0);
  @$pb.TagNumber(1)
  set id($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get session => $_getSZ(1);
  @$pb.TagNumber(2)
  set session($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSession() => $_has(1);
  @$pb.TagNumber(2)
  void clearSession() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get parent => $_getSZ(2);
  @$pb.TagNumber(3)
  set parent($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasParent() => $_has(2);
  @$pb.TagNumber(3)
  void clearParent() => $_clearField(3);

  /// "fork", "branch", "merge" or "abandon".
  @$pb.TagNumber(4)
  $core.String get kind => $_getSZ(3);
  @$pb.TagNumber(4)
  set kind($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasKind() => $_has(3);
  @$pb.TagNumber(4)
  void clearKind() => $_clearField(4);

  /// The parent's timeline item it split at.
  @$pb.TagNumber(5)
  $core.String get forkPoint => $_getSZ(4);
  @$pb.TagNumber(5)
  set forkPoint($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasForkPoint() => $_has(4);
  @$pb.TagNumber(5)
  void clearForkPoint() => $_clearField(5);

  /// The app or tool that asked, as for message sources.
  @$pb.TagNumber(6)
  $core.String get by => $_getSZ(5);
  @$pb.TagNumber(6)
  set by($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasBy() => $_has(5);
  @$pb.TagNumber(6)
  void clearBy() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get atMs => $_getI64(6);
  @$pb.TagNumber(7)
  set atMs($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasAtMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearAtMs() => $_clearField(7);

  /// For a merge: the summary sent to the parent.
  @$pb.TagNumber(8)
  $core.String get detail => $_getSZ(7);
  @$pb.TagNumber(8)
  set detail($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasDetail() => $_has(7);
  @$pb.TagNumber(8)
  void clearDetail() => $_clearField(8);
}

class LineageEvents extends $pb.GeneratedMessage {
  factory LineageEvents({
    $core.Iterable<LineageEvent>? events,
  }) {
    final result = LineageEvents._();
    if (events != null) result.events.addAll(events);
    return result;
  }

  LineageEvents._();

  factory LineageEvents.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LineageEvents()..mergeFromBuffer(data, registry);
  factory LineageEvents.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LineageEvents()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LineageEvents',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: LineageEvents.$_createMessage)
    ..pPM<LineageEvent>(1, _omitFieldNames ? '' : 'events',
        subBuilder: LineageEvent.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LineageEvents clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LineageEvents copyWith(void Function(LineageEvents) updates) =>
      super.copyWith((message) => updates(message as LineageEvents))
          as LineageEvents;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LineageEvents() / LineageEvents.new instead')
  static LineageEvents create() => LineageEvents._();
  static $pb.GeneratedMessage $_createMessage() => LineageEvents._();
  @$core.override
  LineageEvents createEmptyInstance() => LineageEvents._();
  @$core.pragma('dart2js:noInline')
  static LineageEvents getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LineageEvents>(
          LineageEvents.$_createMessage);
  static LineageEvents? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<LineageEvent> get events => $_getList(0);
}

/// One assistant message's token usage. A message is written over several
/// transcript lines, so the hub keeps the largest value it has seen per field.
class UsageEntry extends $pb.GeneratedMessage {
  factory UsageEntry({
    $core.String? session,
    $core.String? messageId,
    $core.String? model,
    $fixnum.Int64? tsMs,
    $fixnum.Int64? input,
    $fixnum.Int64? output,
    $fixnum.Int64? cacheWrite,
    $fixnum.Int64? cacheRead,
  }) {
    final result = UsageEntry._();
    if (session != null) result.session = session;
    if (messageId != null) result.messageId = messageId;
    if (model != null) result.model = model;
    if (tsMs != null) result.tsMs = tsMs;
    if (input != null) result.input = input;
    if (output != null) result.output = output;
    if (cacheWrite != null) result.cacheWrite = cacheWrite;
    if (cacheRead != null) result.cacheRead = cacheRead;
    return result;
  }

  UsageEntry._();

  factory UsageEntry.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UsageEntry()..mergeFromBuffer(data, registry);
  factory UsageEntry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UsageEntry()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UsageEntry',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: UsageEntry.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..aOS(2, _omitFieldNames ? '' : 'messageId')
    ..aOS(3, _omitFieldNames ? '' : 'model')
    ..aInt64(4, _omitFieldNames ? '' : 'tsMs')
    ..aInt64(5, _omitFieldNames ? '' : 'input')
    ..aInt64(6, _omitFieldNames ? '' : 'output')
    ..aInt64(7, _omitFieldNames ? '' : 'cacheWrite')
    ..aInt64(8, _omitFieldNames ? '' : 'cacheRead')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UsageEntry clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UsageEntry copyWith(void Function(UsageEntry) updates) =>
      super.copyWith((message) => updates(message as UsageEntry)) as UsageEntry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UsageEntry() / UsageEntry.new instead')
  static UsageEntry create() => UsageEntry._();
  static $pb.GeneratedMessage $_createMessage() => UsageEntry._();
  @$core.override
  UsageEntry createEmptyInstance() => UsageEntry._();
  @$core.pragma('dart2js:noInline')
  static UsageEntry getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UsageEntry>(UsageEntry.$_createMessage);
  static UsageEntry? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get messageId => $_getSZ(1);
  @$pb.TagNumber(2)
  set messageId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMessageId() => $_has(1);
  @$pb.TagNumber(2)
  void clearMessageId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get model => $_getSZ(2);
  @$pb.TagNumber(3)
  set model($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasModel() => $_has(2);
  @$pb.TagNumber(3)
  void clearModel() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get tsMs => $_getI64(3);
  @$pb.TagNumber(4)
  set tsMs($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTsMs() => $_has(3);
  @$pb.TagNumber(4)
  void clearTsMs() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get input => $_getI64(4);
  @$pb.TagNumber(5)
  set input($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasInput() => $_has(4);
  @$pb.TagNumber(5)
  void clearInput() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get output => $_getI64(5);
  @$pb.TagNumber(6)
  set output($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasOutput() => $_has(5);
  @$pb.TagNumber(6)
  void clearOutput() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get cacheWrite => $_getI64(6);
  @$pb.TagNumber(7)
  set cacheWrite($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasCacheWrite() => $_has(6);
  @$pb.TagNumber(7)
  void clearCacheWrite() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get cacheRead => $_getI64(7);
  @$pb.TagNumber(8)
  set cacheRead($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasCacheRead() => $_has(7);
  @$pb.TagNumber(8)
  void clearCacheRead() => $_clearField(8);
}

class UsageReport extends $pb.GeneratedMessage {
  factory UsageReport({
    $core.Iterable<UsageEntry>? entries,
  }) {
    final result = UsageReport._();
    if (entries != null) result.entries.addAll(entries);
    return result;
  }

  UsageReport._();

  factory UsageReport.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UsageReport()..mergeFromBuffer(data, registry);
  factory UsageReport.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UsageReport()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UsageReport',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: UsageReport.$_createMessage)
    ..pPM<UsageEntry>(1, _omitFieldNames ? '' : 'entries',
        subBuilder: UsageEntry.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UsageReport clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UsageReport copyWith(void Function(UsageReport) updates) =>
      super.copyWith((message) => updates(message as UsageReport))
          as UsageReport;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UsageReport() / UsageReport.new instead')
  static UsageReport create() => UsageReport._();
  static $pb.GeneratedMessage $_createMessage() => UsageReport._();
  @$core.override
  UsageReport createEmptyInstance() => UsageReport._();
  @$core.pragma('dart2js:noInline')
  static UsageReport getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UsageReport>(
          UsageReport.$_createMessage);
  static UsageReport? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<UsageEntry> get entries => $_getList(0);
}

class UsageTotals extends $pb.GeneratedMessage {
  factory UsageTotals({
    $fixnum.Int64? input,
    $fixnum.Int64? output,
    $fixnum.Int64? cacheWrite,
    $fixnum.Int64? cacheRead,
    $fixnum.Int64? messages,
  }) {
    final result = UsageTotals._();
    if (input != null) result.input = input;
    if (output != null) result.output = output;
    if (cacheWrite != null) result.cacheWrite = cacheWrite;
    if (cacheRead != null) result.cacheRead = cacheRead;
    if (messages != null) result.messages = messages;
    return result;
  }

  UsageTotals._();

  factory UsageTotals.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UsageTotals()..mergeFromBuffer(data, registry);
  factory UsageTotals.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UsageTotals()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UsageTotals',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: UsageTotals.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'input')
    ..aInt64(2, _omitFieldNames ? '' : 'output')
    ..aInt64(3, _omitFieldNames ? '' : 'cacheWrite')
    ..aInt64(4, _omitFieldNames ? '' : 'cacheRead')
    ..aInt64(5, _omitFieldNames ? '' : 'messages')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UsageTotals clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UsageTotals copyWith(void Function(UsageTotals) updates) =>
      super.copyWith((message) => updates(message as UsageTotals))
          as UsageTotals;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UsageTotals() / UsageTotals.new instead')
  static UsageTotals create() => UsageTotals._();
  static $pb.GeneratedMessage $_createMessage() => UsageTotals._();
  @$core.override
  UsageTotals createEmptyInstance() => UsageTotals._();
  @$core.pragma('dart2js:noInline')
  static UsageTotals getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UsageTotals>(
          UsageTotals.$_createMessage);
  static UsageTotals? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get input => $_getI64(0);
  @$pb.TagNumber(1)
  set input($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasInput() => $_has(0);
  @$pb.TagNumber(1)
  void clearInput() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get output => $_getI64(1);
  @$pb.TagNumber(2)
  set output($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOutput() => $_has(1);
  @$pb.TagNumber(2)
  void clearOutput() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get cacheWrite => $_getI64(2);
  @$pb.TagNumber(3)
  set cacheWrite($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCacheWrite() => $_has(2);
  @$pb.TagNumber(3)
  void clearCacheWrite() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get cacheRead => $_getI64(3);
  @$pb.TagNumber(4)
  set cacheRead($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCacheRead() => $_has(3);
  @$pb.TagNumber(4)
  void clearCacheRead() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get messages => $_getI64(4);
  @$pb.TagNumber(5)
  set messages($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMessages() => $_has(4);
  @$pb.TagNumber(5)
  void clearMessages() => $_clearField(5);
}

class NodeUsage extends $pb.GeneratedMessage {
  factory NodeUsage({
    $core.String? node,
    UsageTotals? window,
    UsageTotals? today,
    UsageTotals? week,
    PlanUsage? plan,
  }) {
    final result = NodeUsage._();
    if (node != null) result.node = node;
    if (window != null) result.window = window;
    if (today != null) result.today = today;
    if (week != null) result.week = week;
    if (plan != null) result.plan = plan;
    return result;
  }

  NodeUsage._();

  factory NodeUsage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NodeUsage()..mergeFromBuffer(data, registry);
  factory NodeUsage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      NodeUsage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'NodeUsage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: NodeUsage.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'node')
    ..aOM<UsageTotals>(2, _omitFieldNames ? '' : 'window',
        subBuilder: UsageTotals.$_createMessage)
    ..aOM<UsageTotals>(3, _omitFieldNames ? '' : 'today',
        subBuilder: UsageTotals.$_createMessage)
    ..aOM<UsageTotals>(4, _omitFieldNames ? '' : 'week',
        subBuilder: UsageTotals.$_createMessage)
    ..aOM<PlanUsage>(6, _omitFieldNames ? '' : 'plan',
        subBuilder: PlanUsage.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NodeUsage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  NodeUsage copyWith(void Function(NodeUsage) updates) =>
      super.copyWith((message) => updates(message as NodeUsage)) as NodeUsage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use NodeUsage() / NodeUsage.new instead')
  static NodeUsage create() => NodeUsage._();
  static $pb.GeneratedMessage $_createMessage() => NodeUsage._();
  @$core.override
  NodeUsage createEmptyInstance() => NodeUsage._();
  @$core.pragma('dart2js:noInline')
  static NodeUsage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<NodeUsage>(NodeUsage.$_createMessage);
  static NodeUsage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get node => $_getSZ(0);
  @$pb.TagNumber(1)
  set node($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNode() => $_has(0);
  @$pb.TagNumber(1)
  void clearNode() => $_clearField(1);

  /// The last 5 hours (Claude's usage window), since local midnight, and the
  /// last 7 days.
  @$pb.TagNumber(2)
  UsageTotals get window => $_getN(1);
  @$pb.TagNumber(2)
  set window(UsageTotals value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasWindow() => $_has(1);
  @$pb.TagNumber(2)
  void clearWindow() => $_clearField(2);
  @$pb.TagNumber(2)
  UsageTotals ensureWindow() => $_ensure(1);

  @$pb.TagNumber(3)
  UsageTotals get today => $_getN(2);
  @$pb.TagNumber(3)
  set today(UsageTotals value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasToday() => $_has(2);
  @$pb.TagNumber(3)
  void clearToday() => $_clearField(3);
  @$pb.TagNumber(3)
  UsageTotals ensureToday() => $_ensure(2);

  @$pb.TagNumber(4)
  UsageTotals get week => $_getN(3);
  @$pb.TagNumber(4)
  set week(UsageTotals value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasWeek() => $_has(3);
  @$pb.TagNumber(4)
  void clearWeek() => $_clearField(4);
  @$pb.TagNumber(4)
  UsageTotals ensureWeek() => $_ensure(3);

  /// The plan's limits as this node's Claude login reports them.
  @$pb.TagNumber(6)
  PlanUsage get plan => $_getN(4);
  @$pb.TagNumber(6)
  set plan(PlanUsage value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasPlan() => $_has(4);
  @$pb.TagNumber(6)
  void clearPlan() => $_clearField(6);
  @$pb.TagNumber(6)
  PlanUsage ensurePlan() => $_ensure(4);
}

/// A plan limit from `/usage`, e.g. "session" 3% resetting "Oct 12, 3:19am".
class PlanLimit extends $pb.GeneratedMessage {
  factory PlanLimit({
    $core.String? label,
    $core.int? percent,
    $core.String? resets,
  }) {
    final result = PlanLimit._();
    if (label != null) result.label = label;
    if (percent != null) result.percent = percent;
    if (resets != null) result.resets = resets;
    return result;
  }

  PlanLimit._();

  factory PlanLimit.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PlanLimit()..mergeFromBuffer(data, registry);
  factory PlanLimit.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PlanLimit()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PlanLimit',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: PlanLimit.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'label')
    ..aI(2, _omitFieldNames ? '' : 'percent')
    ..aOS(3, _omitFieldNames ? '' : 'resets')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PlanLimit clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PlanLimit copyWith(void Function(PlanLimit) updates) =>
      super.copyWith((message) => updates(message as PlanLimit)) as PlanLimit;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PlanLimit() / PlanLimit.new instead')
  static PlanLimit create() => PlanLimit._();
  static $pb.GeneratedMessage $_createMessage() => PlanLimit._();
  @$core.override
  PlanLimit createEmptyInstance() => PlanLimit._();
  @$core.pragma('dart2js:noInline')
  static PlanLimit getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PlanLimit>(PlanLimit.$_createMessage);
  static PlanLimit? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get label => $_getSZ(0);
  @$pb.TagNumber(1)
  set label($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLabel() => $_has(0);
  @$pb.TagNumber(1)
  void clearLabel() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get percent => $_getIZ(1);
  @$pb.TagNumber(2)
  set percent($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPercent() => $_has(1);
  @$pb.TagNumber(2)
  void clearPercent() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get resets => $_getSZ(2);
  @$pb.TagNumber(3)
  set resets($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasResets() => $_has(2);
  @$pb.TagNumber(3)
  void clearResets() => $_clearField(3);
}

/// What `claude -p /usage` says on a node. The text isn't a stable interface,
/// so the raw output is kept for when the limits can't be read from it.
class PlanUsage extends $pb.GeneratedMessage {
  factory PlanUsage({
    $core.String? node,
    $core.Iterable<PlanLimit>? limits,
    $core.String? raw,
    $fixnum.Int64? checkedMs,
    $core.String? error,
  }) {
    final result = PlanUsage._();
    if (node != null) result.node = node;
    if (limits != null) result.limits.addAll(limits);
    if (raw != null) result.raw = raw;
    if (checkedMs != null) result.checkedMs = checkedMs;
    if (error != null) result.error = error;
    return result;
  }

  PlanUsage._();

  factory PlanUsage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PlanUsage()..mergeFromBuffer(data, registry);
  factory PlanUsage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PlanUsage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PlanUsage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: PlanUsage.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'node')
    ..pPM<PlanLimit>(2, _omitFieldNames ? '' : 'limits',
        subBuilder: PlanLimit.$_createMessage)
    ..aOS(3, _omitFieldNames ? '' : 'raw')
    ..aInt64(4, _omitFieldNames ? '' : 'checkedMs')
    ..aOS(5, _omitFieldNames ? '' : 'error')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PlanUsage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PlanUsage copyWith(void Function(PlanUsage) updates) =>
      super.copyWith((message) => updates(message as PlanUsage)) as PlanUsage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PlanUsage() / PlanUsage.new instead')
  static PlanUsage create() => PlanUsage._();
  static $pb.GeneratedMessage $_createMessage() => PlanUsage._();
  @$core.override
  PlanUsage createEmptyInstance() => PlanUsage._();
  @$core.pragma('dart2js:noInline')
  static PlanUsage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PlanUsage>(PlanUsage.$_createMessage);
  static PlanUsage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get node => $_getSZ(0);
  @$pb.TagNumber(1)
  set node($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNode() => $_has(0);
  @$pb.TagNumber(1)
  void clearNode() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<PlanLimit> get limits => $_getList(1);

  @$pb.TagNumber(3)
  $core.String get raw => $_getSZ(2);
  @$pb.TagNumber(3)
  set raw($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRaw() => $_has(2);
  @$pb.TagNumber(3)
  void clearRaw() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get checkedMs => $_getI64(3);
  @$pb.TagNumber(4)
  set checkedMs($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCheckedMs() => $_has(3);
  @$pb.TagNumber(4)
  void clearCheckedMs() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get error => $_getSZ(4);
  @$pb.TagNumber(5)
  set error($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasError() => $_has(4);
  @$pb.TagNumber(5)
  void clearError() => $_clearField(5);
}

class SessionUsage extends $pb.GeneratedMessage {
  factory SessionUsage({
    $core.String? session,
    UsageTotals? total,
    $fixnum.Int64? lastMs,
  }) {
    final result = SessionUsage._();
    if (session != null) result.session = session;
    if (total != null) result.total = total;
    if (lastMs != null) result.lastMs = lastMs;
    return result;
  }

  SessionUsage._();

  factory SessionUsage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionUsage()..mergeFromBuffer(data, registry);
  factory SessionUsage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SessionUsage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionUsage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: SessionUsage.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..aOM<UsageTotals>(2, _omitFieldNames ? '' : 'total',
        subBuilder: UsageTotals.$_createMessage)
    ..aInt64(3, _omitFieldNames ? '' : 'lastMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionUsage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionUsage copyWith(void Function(SessionUsage) updates) =>
      super.copyWith((message) => updates(message as SessionUsage))
          as SessionUsage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SessionUsage() / SessionUsage.new instead')
  static SessionUsage create() => SessionUsage._();
  static $pb.GeneratedMessage $_createMessage() => SessionUsage._();
  @$core.override
  SessionUsage createEmptyInstance() => SessionUsage._();
  @$core.pragma('dart2js:noInline')
  static SessionUsage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SessionUsage>(
          SessionUsage.$_createMessage);
  static SessionUsage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);

  @$pb.TagNumber(2)
  UsageTotals get total => $_getN(1);
  @$pb.TagNumber(2)
  set total(UsageTotals value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasTotal() => $_has(1);
  @$pb.TagNumber(2)
  void clearTotal() => $_clearField(2);
  @$pb.TagNumber(2)
  UsageTotals ensureTotal() => $_ensure(1);

  @$pb.TagNumber(3)
  $fixnum.Int64 get lastMs => $_getI64(2);
  @$pb.TagNumber(3)
  set lastMs($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLastMs() => $_has(2);
  @$pb.TagNumber(3)
  void clearLastMs() => $_clearField(3);
}

/// GET /api/v1/usage
class UsageSummary extends $pb.GeneratedMessage {
  factory UsageSummary({
    $core.Iterable<NodeUsage>? nodes,
    $core.Iterable<SessionUsage>? sessions,
  }) {
    final result = UsageSummary._();
    if (nodes != null) result.nodes.addAll(nodes);
    if (sessions != null) result.sessions.addAll(sessions);
    return result;
  }

  UsageSummary._();

  factory UsageSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UsageSummary()..mergeFromBuffer(data, registry);
  factory UsageSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UsageSummary()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UsageSummary',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: UsageSummary.$_createMessage)
    ..pPM<NodeUsage>(1, _omitFieldNames ? '' : 'nodes',
        subBuilder: NodeUsage.$_createMessage)
    ..pPM<SessionUsage>(2, _omitFieldNames ? '' : 'sessions',
        subBuilder: SessionUsage.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UsageSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UsageSummary copyWith(void Function(UsageSummary) updates) =>
      super.copyWith((message) => updates(message as UsageSummary))
          as UsageSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UsageSummary() / UsageSummary.new instead')
  static UsageSummary create() => UsageSummary._();
  static $pb.GeneratedMessage $_createMessage() => UsageSummary._();
  @$core.override
  UsageSummary createEmptyInstance() => UsageSummary._();
  @$core.pragma('dart2js:noInline')
  static UsageSummary getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UsageSummary>(
          UsageSummary.$_createMessage);
  static UsageSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<NodeUsage> get nodes => $_getList(0);

  /// Sessions used in the last 7 days, most tokens first.
  @$pb.TagNumber(2)
  $pb.PbList<SessionUsage> get sessions => $_getList(1);
}

/// A provider's place in core's routing policy, as seen by every client.
class ProviderBudget extends $pb.GeneratedMessage {
  factory ProviderBudget({
    $core.String? provider,
    $core.String? model,
    $core.int? rank,
    $core.bool? enabled,
    $core.bool? freeTier,
    $fixnum.Int64? budgetTokens,
    $fixnum.Int64? usedTokens,
    $fixnum.Int64? remainingTokens,
    $core.String? quotaState,
    $core.String? fallbackProvider,
    $core.int? contextWindow,
    $core.Iterable<$core.String>? capabilities,
    $core.String? notes,
  }) {
    final result = ProviderBudget._();
    if (provider != null) result.provider = provider;
    if (model != null) result.model = model;
    if (rank != null) result.rank = rank;
    if (enabled != null) result.enabled = enabled;
    if (freeTier != null) result.freeTier = freeTier;
    if (budgetTokens != null) result.budgetTokens = budgetTokens;
    if (usedTokens != null) result.usedTokens = usedTokens;
    if (remainingTokens != null) result.remainingTokens = remainingTokens;
    if (quotaState != null) result.quotaState = quotaState;
    if (fallbackProvider != null) result.fallbackProvider = fallbackProvider;
    if (contextWindow != null) result.contextWindow = contextWindow;
    if (capabilities != null) result.capabilities.addAll(capabilities);
    if (notes != null) result.notes = notes;
    return result;
  }

  ProviderBudget._();

  factory ProviderBudget.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProviderBudget()..mergeFromBuffer(data, registry);
  factory ProviderBudget.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ProviderBudget()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProviderBudget',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: ProviderBudget.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'provider')
    ..aOS(2, _omitFieldNames ? '' : 'model')
    ..aI(3, _omitFieldNames ? '' : 'rank')
    ..aOB(4, _omitFieldNames ? '' : 'enabled')
    ..aOB(5, _omitFieldNames ? '' : 'freeTier')
    ..aInt64(6, _omitFieldNames ? '' : 'budgetTokens')
    ..aInt64(7, _omitFieldNames ? '' : 'usedTokens')
    ..aInt64(8, _omitFieldNames ? '' : 'remainingTokens')
    ..aOS(9, _omitFieldNames ? '' : 'quotaState')
    ..aOS(10, _omitFieldNames ? '' : 'fallbackProvider')
    ..aI(11, _omitFieldNames ? '' : 'contextWindow')
    ..pPS(12, _omitFieldNames ? '' : 'capabilities')
    ..aOS(13, _omitFieldNames ? '' : 'notes')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProviderBudget clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProviderBudget copyWith(void Function(ProviderBudget) updates) =>
      super.copyWith((message) => updates(message as ProviderBudget))
          as ProviderBudget;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ProviderBudget() / ProviderBudget.new instead')
  static ProviderBudget create() => ProviderBudget._();
  static $pb.GeneratedMessage $_createMessage() => ProviderBudget._();
  @$core.override
  ProviderBudget createEmptyInstance() => ProviderBudget._();
  @$core.pragma('dart2js:noInline')
  static ProviderBudget getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ProviderBudget>(
          ProviderBudget.$_createMessage);
  static ProviderBudget? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get provider => $_getSZ(0);
  @$pb.TagNumber(1)
  set provider($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProvider() => $_has(0);
  @$pb.TagNumber(1)
  void clearProvider() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get model => $_getSZ(1);
  @$pb.TagNumber(2)
  set model($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasModel() => $_has(1);
  @$pb.TagNumber(2)
  void clearModel() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get rank => $_getIZ(2);
  @$pb.TagNumber(3)
  set rank($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRank() => $_has(2);
  @$pb.TagNumber(3)
  void clearRank() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get enabled => $_getBF(3);
  @$pb.TagNumber(4)
  set enabled($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEnabled() => $_has(3);
  @$pb.TagNumber(4)
  void clearEnabled() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get freeTier => $_getBF(4);
  @$pb.TagNumber(5)
  set freeTier($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasFreeTier() => $_has(4);
  @$pb.TagNumber(5)
  void clearFreeTier() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get budgetTokens => $_getI64(5);
  @$pb.TagNumber(6)
  set budgetTokens($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasBudgetTokens() => $_has(5);
  @$pb.TagNumber(6)
  void clearBudgetTokens() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get usedTokens => $_getI64(6);
  @$pb.TagNumber(7)
  set usedTokens($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasUsedTokens() => $_has(6);
  @$pb.TagNumber(7)
  void clearUsedTokens() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get remainingTokens => $_getI64(7);
  @$pb.TagNumber(8)
  set remainingTokens($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasRemainingTokens() => $_has(7);
  @$pb.TagNumber(8)
  void clearRemainingTokens() => $_clearField(8);

  /// "ok", "near_limit", "exhausted" or "unavailable".
  @$pb.TagNumber(9)
  $core.String get quotaState => $_getSZ(8);
  @$pb.TagNumber(9)
  set quotaState($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasQuotaState() => $_has(8);
  @$pb.TagNumber(9)
  void clearQuotaState() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get fallbackProvider => $_getSZ(9);
  @$pb.TagNumber(10)
  set fallbackProvider($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasFallbackProvider() => $_has(9);
  @$pb.TagNumber(10)
  void clearFallbackProvider() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.int get contextWindow => $_getIZ(10);
  @$pb.TagNumber(11)
  set contextWindow($core.int value) => $_setSignedInt32(10, value);
  @$pb.TagNumber(11)
  $core.bool hasContextWindow() => $_has(10);
  @$pb.TagNumber(11)
  void clearContextWindow() => $_clearField(11);

  @$pb.TagNumber(12)
  $pb.PbList<$core.String> get capabilities => $_getList(11);

  /// Why core ranks this model here: privacy notes, free-tier limits, etc.
  @$pb.TagNumber(13)
  $core.String get notes => $_getSZ(12);
  @$pb.TagNumber(13)
  set notes($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasNotes() => $_has(12);
  @$pb.TagNumber(13)
  void clearNotes() => $_clearField(13);
}

/// Core-owned token state for one person. Every authorized client sees the
/// same catalog; budgets and decisions are kept per user.
class TokenStatus extends $pb.GeneratedMessage {
  factory TokenStatus({
    $core.String? user,
    $core.Iterable<ProviderBudget>? providers,
    $fixnum.Int64? updatedMs,
    $core.String? lastDecision,
    $core.String? lastReason,
  }) {
    final result = TokenStatus._();
    if (user != null) result.user = user;
    if (providers != null) result.providers.addAll(providers);
    if (updatedMs != null) result.updatedMs = updatedMs;
    if (lastDecision != null) result.lastDecision = lastDecision;
    if (lastReason != null) result.lastReason = lastReason;
    return result;
  }

  TokenStatus._();

  factory TokenStatus.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TokenStatus()..mergeFromBuffer(data, registry);
  factory TokenStatus.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TokenStatus()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TokenStatus',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: TokenStatus.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'user')
    ..pPM<ProviderBudget>(2, _omitFieldNames ? '' : 'providers',
        subBuilder: ProviderBudget.$_createMessage)
    ..aInt64(3, _omitFieldNames ? '' : 'updatedMs')
    ..aOS(4, _omitFieldNames ? '' : 'lastDecision')
    ..aOS(5, _omitFieldNames ? '' : 'lastReason')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TokenStatus clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TokenStatus copyWith(void Function(TokenStatus) updates) =>
      super.copyWith((message) => updates(message as TokenStatus))
          as TokenStatus;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TokenStatus() / TokenStatus.new instead')
  static TokenStatus create() => TokenStatus._();
  static $pb.GeneratedMessage $_createMessage() => TokenStatus._();
  @$core.override
  TokenStatus createEmptyInstance() => TokenStatus._();
  @$core.pragma('dart2js:noInline')
  static TokenStatus getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TokenStatus>(
          TokenStatus.$_createMessage);
  static TokenStatus? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get user => $_getSZ(0);
  @$pb.TagNumber(1)
  set user($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUser() => $_has(0);
  @$pb.TagNumber(1)
  void clearUser() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<ProviderBudget> get providers => $_getList(1);

  @$pb.TagNumber(3)
  $fixnum.Int64 get updatedMs => $_getI64(2);
  @$pb.TagNumber(3)
  set updatedMs($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUpdatedMs() => $_has(2);
  @$pb.TagNumber(3)
  void clearUpdatedMs() => $_clearField(3);

  /// The last routing decision, and why it was made.
  @$pb.TagNumber(4)
  $core.String get lastDecision => $_getSZ(3);
  @$pb.TagNumber(4)
  set lastDecision($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLastDecision() => $_has(3);
  @$pb.TagNumber(4)
  void clearLastDecision() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get lastReason => $_getSZ(4);
  @$pb.TagNumber(5)
  set lastReason($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasLastReason() => $_has(4);
  @$pb.TagNumber(5)
  void clearLastReason() => $_clearField(5);
}

class TokenStatusList extends $pb.GeneratedMessage {
  factory TokenStatusList({
    $core.Iterable<TokenStatus>? statuses,
  }) {
    final result = TokenStatusList._();
    if (statuses != null) result.statuses.addAll(statuses);
    return result;
  }

  TokenStatusList._();

  factory TokenStatusList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TokenStatusList()..mergeFromBuffer(data, registry);
  factory TokenStatusList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TokenStatusList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TokenStatusList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: TokenStatusList.$_createMessage)
    ..pPM<TokenStatus>(1, _omitFieldNames ? '' : 'statuses',
        subBuilder: TokenStatus.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TokenStatusList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TokenStatusList copyWith(void Function(TokenStatusList) updates) =>
      super.copyWith((message) => updates(message as TokenStatusList))
          as TokenStatusList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TokenStatusList() / TokenStatusList.new instead')
  static TokenStatusList create() => TokenStatusList._();
  static $pb.GeneratedMessage $_createMessage() => TokenStatusList._();
  @$core.override
  TokenStatusList createEmptyInstance() => TokenStatusList._();
  @$core.pragma('dart2js:noInline')
  static TokenStatusList getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TokenStatusList>(
          TokenStatusList.$_createMessage);
  static TokenStatusList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<TokenStatus> get statuses => $_getList(0);
}

/// PUT /api/v1/token/budgets: admin-only changes to the routing policy.
class BudgetSet extends $pb.GeneratedMessage {
  factory BudgetSet({
    $core.String? provider,
    $fixnum.Int64? budgetTokens,
    $core.int? rank,
    $core.bool? enabled,
    $core.String? model,
    $core.String? quotaState,
  }) {
    final result = BudgetSet._();
    if (provider != null) result.provider = provider;
    if (budgetTokens != null) result.budgetTokens = budgetTokens;
    if (rank != null) result.rank = rank;
    if (enabled != null) result.enabled = enabled;
    if (model != null) result.model = model;
    if (quotaState != null) result.quotaState = quotaState;
    return result;
  }

  BudgetSet._();

  factory BudgetSet.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BudgetSet()..mergeFromBuffer(data, registry);
  factory BudgetSet.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      BudgetSet()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BudgetSet',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: BudgetSet.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'provider')
    ..aInt64(2, _omitFieldNames ? '' : 'budgetTokens')
    ..aI(3, _omitFieldNames ? '' : 'rank')
    ..aOB(4, _omitFieldNames ? '' : 'enabled')
    ..aOS(5, _omitFieldNames ? '' : 'model')
    ..aOS(6, _omitFieldNames ? '' : 'quotaState')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BudgetSet clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BudgetSet copyWith(void Function(BudgetSet) updates) =>
      super.copyWith((message) => updates(message as BudgetSet)) as BudgetSet;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use BudgetSet() / BudgetSet.new instead')
  static BudgetSet create() => BudgetSet._();
  static $pb.GeneratedMessage $_createMessage() => BudgetSet._();
  @$core.override
  BudgetSet createEmptyInstance() => BudgetSet._();
  @$core.pragma('dart2js:noInline')
  static BudgetSet getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BudgetSet>(BudgetSet.$_createMessage);
  static BudgetSet? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get provider => $_getSZ(0);
  @$pb.TagNumber(1)
  set provider($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProvider() => $_has(0);
  @$pb.TagNumber(1)
  void clearProvider() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get budgetTokens => $_getI64(1);
  @$pb.TagNumber(2)
  set budgetTokens($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBudgetTokens() => $_has(1);
  @$pb.TagNumber(2)
  void clearBudgetTokens() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get rank => $_getIZ(2);
  @$pb.TagNumber(3)
  set rank($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRank() => $_has(2);
  @$pb.TagNumber(3)
  void clearRank() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get enabled => $_getBF(3);
  @$pb.TagNumber(4)
  set enabled($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEnabled() => $_has(3);
  @$pb.TagNumber(4)
  void clearEnabled() => $_clearField(4);

  /// A provider may hold many models; empty changes the whole provider.
  @$pb.TagNumber(5)
  $core.String get model => $_getSZ(4);
  @$pb.TagNumber(5)
  set model($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasModel() => $_has(4);
  @$pb.TagNumber(5)
  void clearModel() => $_clearField(5);

  /// "ok", "near_limit", "exhausted" or "unavailable"; empty leaves it.
  @$pb.TagNumber(6)
  $core.String get quotaState => $_getSZ(5);
  @$pb.TagNumber(6)
  set quotaState($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasQuotaState() => $_has(5);
  @$pb.TagNumber(6)
  void clearQuotaState() => $_clearField(6);
}

/// A recorded model call, kept by core for budgeting and fallback.
class UsageEvent extends $pb.GeneratedMessage {
  factory UsageEvent({
    $core.String? id,
    $core.String? user,
    $core.String? chat,
    $core.String? session,
    $core.String? taskRole,
    $core.String? provider,
    $core.String? model,
    $fixnum.Int64? inputTokens,
    $fixnum.Int64? outputTokens,
    $fixnum.Int64? cacheWriteTokens,
    $fixnum.Int64? cacheReadTokens,
    $core.double? costUsd,
    $core.String? quotaState,
    $fixnum.Int64? atMs,
  }) {
    final result = UsageEvent._();
    if (id != null) result.id = id;
    if (user != null) result.user = user;
    if (chat != null) result.chat = chat;
    if (session != null) result.session = session;
    if (taskRole != null) result.taskRole = taskRole;
    if (provider != null) result.provider = provider;
    if (model != null) result.model = model;
    if (inputTokens != null) result.inputTokens = inputTokens;
    if (outputTokens != null) result.outputTokens = outputTokens;
    if (cacheWriteTokens != null) result.cacheWriteTokens = cacheWriteTokens;
    if (cacheReadTokens != null) result.cacheReadTokens = cacheReadTokens;
    if (costUsd != null) result.costUsd = costUsd;
    if (quotaState != null) result.quotaState = quotaState;
    if (atMs != null) result.atMs = atMs;
    return result;
  }

  UsageEvent._();

  factory UsageEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UsageEvent()..mergeFromBuffer(data, registry);
  factory UsageEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UsageEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UsageEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: UsageEvent.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'user')
    ..aOS(3, _omitFieldNames ? '' : 'chat')
    ..aOS(4, _omitFieldNames ? '' : 'session')
    ..aOS(5, _omitFieldNames ? '' : 'taskRole')
    ..aOS(6, _omitFieldNames ? '' : 'provider')
    ..aOS(7, _omitFieldNames ? '' : 'model')
    ..aInt64(8, _omitFieldNames ? '' : 'inputTokens')
    ..aInt64(9, _omitFieldNames ? '' : 'outputTokens')
    ..aInt64(10, _omitFieldNames ? '' : 'cacheWriteTokens')
    ..aInt64(11, _omitFieldNames ? '' : 'cacheReadTokens')
    ..aD(12, _omitFieldNames ? '' : 'costUsd')
    ..aOS(13, _omitFieldNames ? '' : 'quotaState')
    ..aInt64(14, _omitFieldNames ? '' : 'atMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UsageEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UsageEvent copyWith(void Function(UsageEvent) updates) =>
      super.copyWith((message) => updates(message as UsageEvent)) as UsageEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UsageEvent() / UsageEvent.new instead')
  static UsageEvent create() => UsageEvent._();
  static $pb.GeneratedMessage $_createMessage() => UsageEvent._();
  @$core.override
  UsageEvent createEmptyInstance() => UsageEvent._();
  @$core.pragma('dart2js:noInline')
  static UsageEvent getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UsageEvent>(UsageEvent.$_createMessage);
  static UsageEvent? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get user => $_getSZ(1);
  @$pb.TagNumber(2)
  set user($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUser() => $_has(1);
  @$pb.TagNumber(2)
  void clearUser() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get chat => $_getSZ(2);
  @$pb.TagNumber(3)
  set chat($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasChat() => $_has(2);
  @$pb.TagNumber(3)
  void clearChat() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get session => $_getSZ(3);
  @$pb.TagNumber(4)
  set session($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSession() => $_has(3);
  @$pb.TagNumber(4)
  void clearSession() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get taskRole => $_getSZ(4);
  @$pb.TagNumber(5)
  set taskRole($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTaskRole() => $_has(4);
  @$pb.TagNumber(5)
  void clearTaskRole() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get provider => $_getSZ(5);
  @$pb.TagNumber(6)
  set provider($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasProvider() => $_has(5);
  @$pb.TagNumber(6)
  void clearProvider() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get model => $_getSZ(6);
  @$pb.TagNumber(7)
  set model($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasModel() => $_has(6);
  @$pb.TagNumber(7)
  void clearModel() => $_clearField(7);

  @$pb.TagNumber(8)
  $fixnum.Int64 get inputTokens => $_getI64(7);
  @$pb.TagNumber(8)
  set inputTokens($fixnum.Int64 value) => $_setInt64(7, value);
  @$pb.TagNumber(8)
  $core.bool hasInputTokens() => $_has(7);
  @$pb.TagNumber(8)
  void clearInputTokens() => $_clearField(8);

  @$pb.TagNumber(9)
  $fixnum.Int64 get outputTokens => $_getI64(8);
  @$pb.TagNumber(9)
  set outputTokens($fixnum.Int64 value) => $_setInt64(8, value);
  @$pb.TagNumber(9)
  $core.bool hasOutputTokens() => $_has(8);
  @$pb.TagNumber(9)
  void clearOutputTokens() => $_clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get cacheWriteTokens => $_getI64(9);
  @$pb.TagNumber(10)
  set cacheWriteTokens($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasCacheWriteTokens() => $_has(9);
  @$pb.TagNumber(10)
  void clearCacheWriteTokens() => $_clearField(10);

  @$pb.TagNumber(11)
  $fixnum.Int64 get cacheReadTokens => $_getI64(10);
  @$pb.TagNumber(11)
  set cacheReadTokens($fixnum.Int64 value) => $_setInt64(10, value);
  @$pb.TagNumber(11)
  $core.bool hasCacheReadTokens() => $_has(10);
  @$pb.TagNumber(11)
  void clearCacheReadTokens() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.double get costUsd => $_getN(11);
  @$pb.TagNumber(12)
  set costUsd($core.double value) => $_setDouble(11, value);
  @$pb.TagNumber(12)
  $core.bool hasCostUsd() => $_has(11);
  @$pb.TagNumber(12)
  void clearCostUsd() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.String get quotaState => $_getSZ(12);
  @$pb.TagNumber(13)
  set quotaState($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasQuotaState() => $_has(12);
  @$pb.TagNumber(13)
  void clearQuotaState() => $_clearField(13);

  @$pb.TagNumber(14)
  $fixnum.Int64 get atMs => $_getI64(13);
  @$pb.TagNumber(14)
  set atMs($fixnum.Int64 value) => $_setInt64(13, value);
  @$pb.TagNumber(14)
  $core.bool hasAtMs() => $_has(13);
  @$pb.TagNumber(14)
  void clearAtMs() => $_clearField(14);
}

class UsageEventList extends $pb.GeneratedMessage {
  factory UsageEventList({
    $core.Iterable<UsageEvent>? events,
  }) {
    final result = UsageEventList._();
    if (events != null) result.events.addAll(events);
    return result;
  }

  UsageEventList._();

  factory UsageEventList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UsageEventList()..mergeFromBuffer(data, registry);
  factory UsageEventList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UsageEventList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UsageEventList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: UsageEventList.$_createMessage)
    ..pPM<UsageEvent>(1, _omitFieldNames ? '' : 'events',
        subBuilder: UsageEvent.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UsageEventList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UsageEventList copyWith(void Function(UsageEventList) updates) =>
      super.copyWith((message) => updates(message as UsageEventList))
          as UsageEventList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UsageEventList() / UsageEventList.new instead')
  static UsageEventList create() => UsageEventList._();
  static $pb.GeneratedMessage $_createMessage() => UsageEventList._();
  @$core.override
  UsageEventList createEmptyInstance() => UsageEventList._();
  @$core.pragma('dart2js:noInline')
  static UsageEventList getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UsageEventList>(
          UsageEventList.$_createMessage);
  static UsageEventList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<UsageEvent> get events => $_getList(0);
}

/// A folder on a node that new projects are made in, e.g. ~/projects.
class WorkspaceRoot extends $pb.GeneratedMessage {
  factory WorkspaceRoot({
    $core.String? node,
    $core.String? path,
  }) {
    final result = WorkspaceRoot._();
    if (node != null) result.node = node;
    if (path != null) result.path = path;
    return result;
  }

  WorkspaceRoot._();

  factory WorkspaceRoot.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkspaceRoot()..mergeFromBuffer(data, registry);
  factory WorkspaceRoot.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WorkspaceRoot()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WorkspaceRoot',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: WorkspaceRoot.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'node')
    ..aOS(2, _omitFieldNames ? '' : 'path')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkspaceRoot clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WorkspaceRoot copyWith(void Function(WorkspaceRoot) updates) =>
      super.copyWith((message) => updates(message as WorkspaceRoot))
          as WorkspaceRoot;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WorkspaceRoot() / WorkspaceRoot.new instead')
  static WorkspaceRoot create() => WorkspaceRoot._();
  static $pb.GeneratedMessage $_createMessage() => WorkspaceRoot._();
  @$core.override
  WorkspaceRoot createEmptyInstance() => WorkspaceRoot._();
  @$core.pragma('dart2js:noInline')
  static WorkspaceRoot getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WorkspaceRoot>(
          WorkspaceRoot.$_createMessage);
  static WorkspaceRoot? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get node => $_getSZ(0);
  @$pb.TagNumber(1)
  set node($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNode() => $_has(0);
  @$pb.TagNumber(1)
  void clearNode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get path => $_getSZ(1);
  @$pb.TagNumber(2)
  set path($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPath() => $_has(1);
  @$pb.TagNumber(2)
  void clearPath() => $_clearField(2);
}

/// GET /api/v1/workspaces; PUT adds a root, DELETE (same body) removes it.
class Workspaces extends $pb.GeneratedMessage {
  factory Workspaces({
    $core.Iterable<WorkspaceRoot>? roots,
  }) {
    final result = Workspaces._();
    if (roots != null) result.roots.addAll(roots);
    return result;
  }

  Workspaces._();

  factory Workspaces.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Workspaces()..mergeFromBuffer(data, registry);
  factory Workspaces.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Workspaces()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Workspaces',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: Workspaces.$_createMessage)
    ..pPM<WorkspaceRoot>(1, _omitFieldNames ? '' : 'roots',
        subBuilder: WorkspaceRoot.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Workspaces clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Workspaces copyWith(void Function(Workspaces) updates) =>
      super.copyWith((message) => updates(message as Workspaces)) as Workspaces;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Workspaces() / Workspaces.new instead')
  static Workspaces create() => Workspaces._();
  static $pb.GeneratedMessage $_createMessage() => Workspaces._();
  @$core.override
  Workspaces createEmptyInstance() => Workspaces._();
  @$core.pragma('dart2js:noInline')
  static Workspaces getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Workspaces>(Workspaces.$_createMessage);
  static Workspaces? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<WorkspaceRoot> get roots => $_getList(0);
}

/// A file in the hub's central store: something a session read or wrote,
/// or that someone attached. Content is stored once per SHA-256.
class Artifact extends $pb.GeneratedMessage {
  factory Artifact({
    $core.String? id,
    $core.String? sha256,
    $core.String? name,
    $core.String? mime,
    $fixnum.Int64? size,
    $core.String? session,
    $core.String? node,
    $core.String? origin,
    $core.String? path,
    $core.String? toolUseId,
    $fixnum.Int64? createdMs,
    $core.String? note,
    $core.String? owner,
  }) {
    final result = Artifact._();
    if (id != null) result.id = id;
    if (sha256 != null) result.sha256 = sha256;
    if (name != null) result.name = name;
    if (mime != null) result.mime = mime;
    if (size != null) result.size = size;
    if (session != null) result.session = session;
    if (node != null) result.node = node;
    if (origin != null) result.origin = origin;
    if (path != null) result.path = path;
    if (toolUseId != null) result.toolUseId = toolUseId;
    if (createdMs != null) result.createdMs = createdMs;
    if (note != null) result.note = note;
    if (owner != null) result.owner = owner;
    return result;
  }

  Artifact._();

  factory Artifact.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Artifact()..mergeFromBuffer(data, registry);
  factory Artifact.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Artifact()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Artifact',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: Artifact.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'sha256')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOS(4, _omitFieldNames ? '' : 'mime')
    ..aInt64(5, _omitFieldNames ? '' : 'size')
    ..aOS(6, _omitFieldNames ? '' : 'session')
    ..aOS(7, _omitFieldNames ? '' : 'node')
    ..aOS(8, _omitFieldNames ? '' : 'origin')
    ..aOS(9, _omitFieldNames ? '' : 'path')
    ..aOS(10, _omitFieldNames ? '' : 'toolUseId')
    ..aInt64(11, _omitFieldNames ? '' : 'createdMs')
    ..aOS(12, _omitFieldNames ? '' : 'note')
    ..aOS(13, _omitFieldNames ? '' : 'owner')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Artifact clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Artifact copyWith(void Function(Artifact) updates) =>
      super.copyWith((message) => updates(message as Artifact)) as Artifact;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Artifact() / Artifact.new instead')
  static Artifact create() => Artifact._();
  static $pb.GeneratedMessage $_createMessage() => Artifact._();
  @$core.override
  Artifact createEmptyInstance() => Artifact._();
  @$core.pragma('dart2js:noInline')
  static Artifact getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Artifact>(Artifact.$_createMessage);
  static Artifact? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get sha256 => $_getSZ(1);
  @$pb.TagNumber(2)
  set sha256($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSha256() => $_has(1);
  @$pb.TagNumber(2)
  void clearSha256() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get mime => $_getSZ(3);
  @$pb.TagNumber(4)
  set mime($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMime() => $_has(3);
  @$pb.TagNumber(4)
  void clearMime() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get size => $_getI64(4);
  @$pb.TagNumber(5)
  set size($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSize() => $_has(4);
  @$pb.TagNumber(5)
  void clearSize() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get session => $_getSZ(5);
  @$pb.TagNumber(6)
  set session($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSession() => $_has(5);
  @$pb.TagNumber(6)
  void clearSession() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get node => $_getSZ(6);
  @$pb.TagNumber(7)
  set node($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasNode() => $_has(6);
  @$pb.TagNumber(7)
  void clearNode() => $_clearField(7);

  /// "read" or "write" (by a tool), "attachment" (sent with a message) or
  /// "upload".
  @$pb.TagNumber(8)
  $core.String get origin => $_getSZ(7);
  @$pb.TagNumber(8)
  set origin($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasOrigin() => $_has(7);
  @$pb.TagNumber(8)
  void clearOrigin() => $_clearField(8);

  /// Where it was on the node, if it came from a tool call.
  @$pb.TagNumber(9)
  $core.String get path => $_getSZ(8);
  @$pb.TagNumber(9)
  set path($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasPath() => $_has(8);
  @$pb.TagNumber(9)
  void clearPath() => $_clearField(9);

  /// The tool call it belongs to, so the app can show it on that card.
  @$pb.TagNumber(10)
  $core.String get toolUseId => $_getSZ(9);
  @$pb.TagNumber(10)
  set toolUseId($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasToolUseId() => $_has(9);
  @$pb.TagNumber(10)
  void clearToolUseId() => $_clearField(10);

  @$pb.TagNumber(11)
  $fixnum.Int64 get createdMs => $_getI64(10);
  @$pb.TagNumber(11)
  set createdMs($fixnum.Int64 value) => $_setInt64(10, value);
  @$pb.TagNumber(11)
  $core.bool hasCreatedMs() => $_has(10);
  @$pb.TagNumber(11)
  void clearCreatedMs() => $_clearField(11);

  /// Written by whoever attached it.
  @$pb.TagNumber(12)
  $core.String get note => $_getSZ(11);
  @$pb.TagNumber(12)
  set note($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasNote() => $_has(11);
  @$pb.TagNumber(12)
  void clearNote() => $_clearField(12);

  /// The user who saved it, for artifacts that belong to no session.
  @$pb.TagNumber(13)
  $core.String get owner => $_getSZ(12);
  @$pb.TagNumber(13)
  set owner($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasOwner() => $_has(12);
  @$pb.TagNumber(13)
  void clearOwner() => $_clearField(13);
}

/// POST /api/v1/sessions/{id}/keys. keys are pressed in order: Enter,
/// Escape, Up, Down, Left, Right, Tab, BTab (Shift+Tab), Space, Backspace,
/// or a single character; text, if set, is typed after them.
class SendKeys extends $pb.GeneratedMessage {
  factory SendKeys({
    $core.String? session,
    $core.Iterable<$core.String>? keys,
    $core.String? text,
  }) {
    final result = SendKeys._();
    if (session != null) result.session = session;
    if (keys != null) result.keys.addAll(keys);
    if (text != null) result.text = text;
    return result;
  }

  SendKeys._();

  factory SendKeys.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SendKeys()..mergeFromBuffer(data, registry);
  factory SendKeys.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SendKeys()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SendKeys',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: SendKeys.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..pPS(2, _omitFieldNames ? '' : 'keys')
    ..aOS(3, _omitFieldNames ? '' : 'text')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendKeys clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SendKeys copyWith(void Function(SendKeys) updates) =>
      super.copyWith((message) => updates(message as SendKeys)) as SendKeys;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SendKeys() / SendKeys.new instead')
  static SendKeys create() => SendKeys._();
  static $pb.GeneratedMessage $_createMessage() => SendKeys._();
  @$core.override
  SendKeys createEmptyInstance() => SendKeys._();
  @$core.pragma('dart2js:noInline')
  static SendKeys getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SendKeys>(SendKeys.$_createMessage);
  static SendKeys? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get keys => $_getList(1);

  @$pb.TagNumber(3)
  $core.String get text => $_getSZ(2);
  @$pb.TagNumber(3)
  set text($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasText() => $_has(2);
  @$pb.TagNumber(3)
  void clearText() => $_clearField(3);
}

/// POST /api/v1/sessions/{id}/mode. With revert_after_ms the hub puts the
/// current mode back after that long.
class SetPermissionMode extends $pb.GeneratedMessage {
  factory SetPermissionMode({
    $core.String? session,
    $core.String? mode,
    $fixnum.Int64? revertAfterMs,
  }) {
    final result = SetPermissionMode._();
    if (session != null) result.session = session;
    if (mode != null) result.mode = mode;
    if (revertAfterMs != null) result.revertAfterMs = revertAfterMs;
    return result;
  }

  SetPermissionMode._();

  factory SetPermissionMode.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetPermissionMode()..mergeFromBuffer(data, registry);
  factory SetPermissionMode.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetPermissionMode()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetPermissionMode',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: SetPermissionMode.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..aOS(2, _omitFieldNames ? '' : 'mode')
    ..aInt64(3, _omitFieldNames ? '' : 'revertAfterMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetPermissionMode clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetPermissionMode copyWith(void Function(SetPermissionMode) updates) =>
      super.copyWith((message) => updates(message as SetPermissionMode))
          as SetPermissionMode;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SetPermissionMode() / SetPermissionMode.new instead')
  static SetPermissionMode create() => SetPermissionMode._();
  static $pb.GeneratedMessage $_createMessage() => SetPermissionMode._();
  @$core.override
  SetPermissionMode createEmptyInstance() => SetPermissionMode._();
  @$core.pragma('dart2js:noInline')
  static SetPermissionMode getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SetPermissionMode>(
          SetPermissionMode.$_createMessage);
  static SetPermissionMode? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get mode => $_getSZ(1);
  @$pb.TagNumber(2)
  set mode($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMode() => $_has(1);
  @$pb.TagNumber(2)
  void clearMode() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get revertAfterMs => $_getI64(2);
  @$pb.TagNumber(3)
  set revertAfterMs($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRevertAfterMs() => $_has(2);
  @$pb.TagNumber(3)
  void clearRevertAfterMs() => $_clearField(3);
}

class CommandResult extends $pb.GeneratedMessage {
  factory CommandResult({
    $core.String? session,
    $core.String? command,
    $core.String? error,
  }) {
    final result = CommandResult._();
    if (session != null) result.session = session;
    if (command != null) result.command = command;
    if (error != null) result.error = error;
    return result;
  }

  CommandResult._();

  factory CommandResult.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CommandResult()..mergeFromBuffer(data, registry);
  factory CommandResult.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CommandResult()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CommandResult',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: CommandResult.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..aOS(2, _omitFieldNames ? '' : 'command')
    ..aOS(3, _omitFieldNames ? '' : 'error')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommandResult clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommandResult copyWith(void Function(CommandResult) updates) =>
      super.copyWith((message) => updates(message as CommandResult))
          as CommandResult;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CommandResult() / CommandResult.new instead')
  static CommandResult create() => CommandResult._();
  static $pb.GeneratedMessage $_createMessage() => CommandResult._();
  @$core.override
  CommandResult createEmptyInstance() => CommandResult._();
  @$core.pragma('dart2js:noInline')
  static CommandResult getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CommandResult>(
          CommandResult.$_createMessage);
  static CommandResult? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);

  /// "interrupt".
  @$pb.TagNumber(2)
  $core.String get command => $_getSZ(1);
  @$pb.TagNumber(2)
  set command($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCommand() => $_has(1);
  @$pb.TagNumber(2)
  void clearCommand() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get error => $_getSZ(2);
  @$pb.TagNumber(3)
  set error($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasError() => $_has(2);
  @$pb.TagNumber(3)
  void clearError() => $_clearField(3);
}

class SyncResult extends $pb.GeneratedMessage {
  factory SyncResult({
    $core.String? id,
    $core.String? chat,
    $core.String? direction,
    $core.bool? ok,
    $core.String? error,
    $core.String? cwd,
    $core.String? head,
    $core.bool? changed,
  }) {
    final result = SyncResult._();
    if (id != null) result.id = id;
    if (chat != null) result.chat = chat;
    if (direction != null) result.direction = direction;
    if (ok != null) result.ok = ok;
    if (error != null) result.error = error;
    if (cwd != null) result.cwd = cwd;
    if (head != null) result.head = head;
    if (changed != null) result.changed = changed;
    return result;
  }

  SyncResult._();

  factory SyncResult.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncResult()..mergeFromBuffer(data, registry);
  factory SyncResult.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SyncResult()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SyncResult',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: SyncResult.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'chat')
    ..aOS(3, _omitFieldNames ? '' : 'direction')
    ..aOB(4, _omitFieldNames ? '' : 'ok')
    ..aOS(5, _omitFieldNames ? '' : 'error')
    ..aOS(6, _omitFieldNames ? '' : 'cwd')
    ..aOS(7, _omitFieldNames ? '' : 'head')
    ..aOB(8, _omitFieldNames ? '' : 'changed')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncResult clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SyncResult copyWith(void Function(SyncResult) updates) =>
      super.copyWith((message) => updates(message as SyncResult)) as SyncResult;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SyncResult() / SyncResult.new instead')
  static SyncResult create() => SyncResult._();
  static $pb.GeneratedMessage $_createMessage() => SyncResult._();
  @$core.override
  SyncResult createEmptyInstance() => SyncResult._();
  @$core.pragma('dart2js:noInline')
  static SyncResult getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SyncResult>(SyncResult.$_createMessage);
  static SyncResult? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get chat => $_getSZ(1);
  @$pb.TagNumber(2)
  set chat($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasChat() => $_has(1);
  @$pb.TagNumber(2)
  void clearChat() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get direction => $_getSZ(2);
  @$pb.TagNumber(3)
  set direction($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDirection() => $_has(2);
  @$pb.TagNumber(3)
  void clearDirection() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get ok => $_getBF(3);
  @$pb.TagNumber(4)
  set ok($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasOk() => $_has(3);
  @$pb.TagNumber(4)
  void clearOk() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get error => $_getSZ(4);
  @$pb.TagNumber(5)
  set error($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasError() => $_has(4);
  @$pb.TagNumber(5)
  void clearError() => $_clearField(5);

  /// The folder the sync used, which a pull may have chosen.
  @$pb.TagNumber(6)
  $core.String get cwd => $_getSZ(5);
  @$pb.TagNumber(6)
  set cwd($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCwd() => $_has(5);
  @$pb.TagNumber(6)
  void clearCwd() => $_clearField(6);

  /// The commit the folder is at afterwards.
  @$pb.TagNumber(7)
  $core.String get head => $_getSZ(6);
  @$pb.TagNumber(7)
  set head($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasHead() => $_has(6);
  @$pb.TagNumber(7)
  void clearHead() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.bool get changed => $_getBF(7);
  @$pb.TagNumber(8)
  set changed($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasChanged() => $_has(7);
  @$pb.TagNumber(8)
  void clearChanged() => $_clearField(8);
}

/// ExecResult is how an AgentCommand.Exec went. The top-level fields are the
/// whole run: the last step's exit code, and every step's output joined.
class ExecResult extends $pb.GeneratedMessage {
  factory ExecResult({
    $core.String? id,
    $core.int? exitCode,
    $core.String? stdout,
    $core.String? stderr,
    $core.bool? truncated,
    $core.bool? timedOut,
    $fixnum.Int64? durationMs,
    $core.String? error,
    $core.Iterable<ExecStep>? steps,
  }) {
    final result = ExecResult._();
    if (id != null) result.id = id;
    if (exitCode != null) result.exitCode = exitCode;
    if (stdout != null) result.stdout = stdout;
    if (stderr != null) result.stderr = stderr;
    if (truncated != null) result.truncated = truncated;
    if (timedOut != null) result.timedOut = timedOut;
    if (durationMs != null) result.durationMs = durationMs;
    if (error != null) result.error = error;
    if (steps != null) result.steps.addAll(steps);
    return result;
  }

  ExecResult._();

  factory ExecResult.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExecResult()..mergeFromBuffer(data, registry);
  factory ExecResult.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExecResult()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ExecResult',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: ExecResult.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aI(2, _omitFieldNames ? '' : 'exitCode')
    ..aOS(3, _omitFieldNames ? '' : 'stdout')
    ..aOS(4, _omitFieldNames ? '' : 'stderr')
    ..aOB(5, _omitFieldNames ? '' : 'truncated')
    ..aOB(6, _omitFieldNames ? '' : 'timedOut')
    ..aInt64(7, _omitFieldNames ? '' : 'durationMs')
    ..aOS(8, _omitFieldNames ? '' : 'error')
    ..pPM<ExecStep>(9, _omitFieldNames ? '' : 'steps',
        subBuilder: ExecStep.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExecResult clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExecResult copyWith(void Function(ExecResult) updates) =>
      super.copyWith((message) => updates(message as ExecResult)) as ExecResult;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ExecResult() / ExecResult.new instead')
  static ExecResult create() => ExecResult._();
  static $pb.GeneratedMessage $_createMessage() => ExecResult._();
  @$core.override
  ExecResult createEmptyInstance() => ExecResult._();
  @$core.pragma('dart2js:noInline')
  static ExecResult getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ExecResult>(ExecResult.$_createMessage);
  static ExecResult? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get exitCode => $_getIZ(1);
  @$pb.TagNumber(2)
  set exitCode($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasExitCode() => $_has(1);
  @$pb.TagNumber(2)
  void clearExitCode() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get stdout => $_getSZ(2);
  @$pb.TagNumber(3)
  set stdout($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasStdout() => $_has(2);
  @$pb.TagNumber(3)
  void clearStdout() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get stderr => $_getSZ(3);
  @$pb.TagNumber(4)
  set stderr($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasStderr() => $_has(3);
  @$pb.TagNumber(4)
  void clearStderr() => $_clearField(4);

  /// Output passed max_bytes and what is over it was dropped.
  @$pb.TagNumber(5)
  $core.bool get truncated => $_getBF(4);
  @$pb.TagNumber(5)
  set truncated($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTruncated() => $_has(4);
  @$pb.TagNumber(5)
  void clearTruncated() => $_clearField(5);

  /// The run passed its timeout and the agent killed it.
  @$pb.TagNumber(6)
  $core.bool get timedOut => $_getBF(5);
  @$pb.TagNumber(6)
  set timedOut($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTimedOut() => $_has(5);
  @$pb.TagNumber(6)
  void clearTimedOut() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get durationMs => $_getI64(6);
  @$pb.TagNumber(7)
  set durationMs($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDurationMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearDurationMs() => $_clearField(7);

  /// Set when nothing could be run at all (no such folder, no shell).
  @$pb.TagNumber(8)
  $core.String get error => $_getSZ(7);
  @$pb.TagNumber(8)
  set error($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasError() => $_has(7);
  @$pb.TagNumber(8)
  void clearError() => $_clearField(8);

  @$pb.TagNumber(9)
  $pb.PbList<ExecStep> get steps => $_getList(8);
}

class ExecStep extends $pb.GeneratedMessage {
  factory ExecStep({
    $core.String? command,
    $core.int? exitCode,
    $core.String? stdout,
    $core.String? stderr,
    $core.bool? truncated,
    $core.bool? timedOut,
    $fixnum.Int64? durationMs,
    $core.bool? skipped,
    $core.String? error,
  }) {
    final result = ExecStep._();
    if (command != null) result.command = command;
    if (exitCode != null) result.exitCode = exitCode;
    if (stdout != null) result.stdout = stdout;
    if (stderr != null) result.stderr = stderr;
    if (truncated != null) result.truncated = truncated;
    if (timedOut != null) result.timedOut = timedOut;
    if (durationMs != null) result.durationMs = durationMs;
    if (skipped != null) result.skipped = skipped;
    if (error != null) result.error = error;
    return result;
  }

  ExecStep._();

  factory ExecStep.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExecStep()..mergeFromBuffer(data, registry);
  factory ExecStep.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ExecStep()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ExecStep',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: ExecStep.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'command')
    ..aI(2, _omitFieldNames ? '' : 'exitCode')
    ..aOS(3, _omitFieldNames ? '' : 'stdout')
    ..aOS(4, _omitFieldNames ? '' : 'stderr')
    ..aOB(5, _omitFieldNames ? '' : 'truncated')
    ..aOB(6, _omitFieldNames ? '' : 'timedOut')
    ..aInt64(7, _omitFieldNames ? '' : 'durationMs')
    ..aOB(8, _omitFieldNames ? '' : 'skipped')
    ..aOS(9, _omitFieldNames ? '' : 'error')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExecStep clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ExecStep copyWith(void Function(ExecStep) updates) =>
      super.copyWith((message) => updates(message as ExecStep)) as ExecStep;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ExecStep() / ExecStep.new instead')
  static ExecStep create() => ExecStep._();
  static $pb.GeneratedMessage $_createMessage() => ExecStep._();
  @$core.override
  ExecStep createEmptyInstance() => ExecStep._();
  @$core.pragma('dart2js:noInline')
  static ExecStep getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ExecStep>(ExecStep.$_createMessage);
  static ExecStep? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get command => $_getSZ(0);
  @$pb.TagNumber(1)
  set command($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCommand() => $_has(0);
  @$pb.TagNumber(1)
  void clearCommand() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get exitCode => $_getIZ(1);
  @$pb.TagNumber(2)
  set exitCode($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasExitCode() => $_has(1);
  @$pb.TagNumber(2)
  void clearExitCode() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get stdout => $_getSZ(2);
  @$pb.TagNumber(3)
  set stdout($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasStdout() => $_has(2);
  @$pb.TagNumber(3)
  void clearStdout() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get stderr => $_getSZ(3);
  @$pb.TagNumber(4)
  set stderr($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasStderr() => $_has(3);
  @$pb.TagNumber(4)
  void clearStderr() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get truncated => $_getBF(4);
  @$pb.TagNumber(5)
  set truncated($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTruncated() => $_has(4);
  @$pb.TagNumber(5)
  void clearTruncated() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get timedOut => $_getBF(5);
  @$pb.TagNumber(6)
  set timedOut($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTimedOut() => $_has(5);
  @$pb.TagNumber(6)
  void clearTimedOut() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get durationMs => $_getI64(6);
  @$pb.TagNumber(7)
  set durationMs($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDurationMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearDurationMs() => $_clearField(7);

  /// Not run: an earlier step failed.
  @$pb.TagNumber(8)
  $core.bool get skipped => $_getBF(7);
  @$pb.TagNumber(8)
  set skipped($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasSkipped() => $_has(7);
  @$pb.TagNumber(8)
  void clearSkipped() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get error => $_getSZ(8);
  @$pb.TagNumber(9)
  set error($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasError() => $_has(8);
  @$pb.TagNumber(9)
  void clearError() => $_clearField(9);
}

/// FileResult is how an AgentCommand.FileOp went.
class FileResult extends $pb.GeneratedMessage {
  factory FileResult({
    $core.String? id,
    $core.bool? ok,
    $core.String? error,
    $core.String? content,
    $core.bool? truncated,
    $fixnum.Int64? size,
    $core.int? lines,
    $core.int? firstLine,
    $core.int? replacements,
    $core.String? path,
  }) {
    final result = FileResult._();
    if (id != null) result.id = id;
    if (ok != null) result.ok = ok;
    if (error != null) result.error = error;
    if (content != null) result.content = content;
    if (truncated != null) result.truncated = truncated;
    if (size != null) result.size = size;
    if (lines != null) result.lines = lines;
    if (firstLine != null) result.firstLine = firstLine;
    if (replacements != null) result.replacements = replacements;
    if (path != null) result.path = path;
    return result;
  }

  FileResult._();

  factory FileResult.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FileResult()..mergeFromBuffer(data, registry);
  factory FileResult.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      FileResult()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FileResult',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: FileResult.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOB(2, _omitFieldNames ? '' : 'ok')
    ..aOS(3, _omitFieldNames ? '' : 'error')
    ..aOS(4, _omitFieldNames ? '' : 'content')
    ..aOB(5, _omitFieldNames ? '' : 'truncated')
    ..aInt64(6, _omitFieldNames ? '' : 'size')
    ..aI(7, _omitFieldNames ? '' : 'lines')
    ..aI(8, _omitFieldNames ? '' : 'firstLine')
    ..aI(9, _omitFieldNames ? '' : 'replacements')
    ..aOS(10, _omitFieldNames ? '' : 'path')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FileResult clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FileResult copyWith(void Function(FileResult) updates) =>
      super.copyWith((message) => updates(message as FileResult)) as FileResult;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use FileResult() / FileResult.new instead')
  static FileResult create() => FileResult._();
  static $pb.GeneratedMessage $_createMessage() => FileResult._();
  @$core.override
  FileResult createEmptyInstance() => FileResult._();
  @$core.pragma('dart2js:noInline')
  static FileResult getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<FileResult>(FileResult.$_createMessage);
  static FileResult? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get ok => $_getBF(1);
  @$pb.TagNumber(2)
  set ok($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOk() => $_has(1);
  @$pb.TagNumber(2)
  void clearOk() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get error => $_getSZ(2);
  @$pb.TagNumber(3)
  set error($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasError() => $_has(2);
  @$pb.TagNumber(3)
  void clearError() => $_clearField(3);

  /// read: the lines asked for, joined by \n.
  @$pb.TagNumber(4)
  $core.String get content => $_getSZ(3);
  @$pb.TagNumber(4)
  set content($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasContent() => $_has(3);
  @$pb.TagNumber(4)
  void clearContent() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get truncated => $_getBF(4);
  @$pb.TagNumber(5)
  set truncated($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTruncated() => $_has(4);
  @$pb.TagNumber(5)
  void clearTruncated() => $_clearField(5);

  /// The file's size and line count after the operation.
  @$pb.TagNumber(6)
  $fixnum.Int64 get size => $_getI64(5);
  @$pb.TagNumber(6)
  set size($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSize() => $_has(5);
  @$pb.TagNumber(6)
  void clearSize() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get lines => $_getIZ(6);
  @$pb.TagNumber(7)
  set lines($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasLines() => $_has(6);
  @$pb.TagNumber(7)
  void clearLines() => $_clearField(7);

  /// read: the 1-based line content starts at.
  @$pb.TagNumber(8)
  $core.int get firstLine => $_getIZ(7);
  @$pb.TagNumber(8)
  set firstLine($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasFirstLine() => $_has(7);
  @$pb.TagNumber(8)
  void clearFirstLine() => $_clearField(8);

  /// edit: how many occurrences were replaced.
  @$pb.TagNumber(9)
  $core.int get replacements => $_getIZ(8);
  @$pb.TagNumber(9)
  set replacements($core.int value) => $_setSignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasReplacements() => $_has(8);
  @$pb.TagNumber(9)
  void clearReplacements() => $_clearField(9);

  /// The path the node used, after ~ and environment variables.
  @$pb.TagNumber(10)
  $core.String get path => $_getSZ(9);
  @$pb.TagNumber(10)
  set path($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasPath() => $_has(9);
  @$pb.TagNumber(10)
  void clearPath() => $_clearField(10);
}

/// JobLogPage answers an AgentCommand.JobLogQuery.
class JobLogPage extends $pb.GeneratedMessage {
  factory JobLogPage({
    $core.String? id,
    $core.Iterable<$core.String>? lines,
    $core.int? firstLine,
    $core.int? totalLines,
    $fixnum.Int64? nextOffset,
    $core.bool? truncated,
    $core.String? error,
    $core.int? matched,
  }) {
    final result = JobLogPage._();
    if (id != null) result.id = id;
    if (lines != null) result.lines.addAll(lines);
    if (firstLine != null) result.firstLine = firstLine;
    if (totalLines != null) result.totalLines = totalLines;
    if (nextOffset != null) result.nextOffset = nextOffset;
    if (truncated != null) result.truncated = truncated;
    if (error != null) result.error = error;
    if (matched != null) result.matched = matched;
    return result;
  }

  JobLogPage._();

  factory JobLogPage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      JobLogPage()..mergeFromBuffer(data, registry);
  factory JobLogPage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      JobLogPage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'JobLogPage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: JobLogPage.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..pPS(2, _omitFieldNames ? '' : 'lines')
    ..aI(3, _omitFieldNames ? '' : 'firstLine')
    ..aI(4, _omitFieldNames ? '' : 'totalLines')
    ..aInt64(5, _omitFieldNames ? '' : 'nextOffset')
    ..aOB(6, _omitFieldNames ? '' : 'truncated')
    ..aOS(7, _omitFieldNames ? '' : 'error')
    ..aI(8, _omitFieldNames ? '' : 'matched')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JobLogPage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JobLogPage copyWith(void Function(JobLogPage) updates) =>
      super.copyWith((message) => updates(message as JobLogPage)) as JobLogPage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use JobLogPage() / JobLogPage.new instead')
  static JobLogPage create() => JobLogPage._();
  static $pb.GeneratedMessage $_createMessage() => JobLogPage._();
  @$core.override
  JobLogPage createEmptyInstance() => JobLogPage._();
  @$core.pragma('dart2js:noInline')
  static JobLogPage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<JobLogPage>(JobLogPage.$_createMessage);
  static JobLogPage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get lines => $_getList(1);

  /// The 1-based line lines[0] is, counting from the start of the file.
  @$pb.TagNumber(3)
  $core.int get firstLine => $_getIZ(2);
  @$pb.TagNumber(3)
  set firstLine($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFirstLine() => $_has(2);
  @$pb.TagNumber(3)
  void clearFirstLine() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get totalLines => $_getIZ(3);
  @$pb.TagNumber(4)
  set totalLines($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTotalLines() => $_has(3);
  @$pb.TagNumber(4)
  void clearTotalLines() => $_clearField(4);

  /// The byte offset just past what was read, for the next since_offset.
  @$pb.TagNumber(5)
  $fixnum.Int64 get nextOffset => $_getI64(4);
  @$pb.TagNumber(5)
  set nextOffset($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasNextOffset() => $_has(4);
  @$pb.TagNumber(5)
  void clearNextOffset() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get truncated => $_getBF(5);
  @$pb.TagNumber(6)
  set truncated($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTruncated() => $_has(5);
  @$pb.TagNumber(6)
  void clearTruncated() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get error => $_getSZ(6);
  @$pb.TagNumber(7)
  set error($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasError() => $_has(6);
  @$pb.TagNumber(7)
  void clearError() => $_clearField(7);

  /// How many lines matched, when match was given.
  @$pb.TagNumber(8)
  $core.int get matched => $_getIZ(7);
  @$pb.TagNumber(8)
  set matched($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasMatched() => $_has(7);
  @$pb.TagNumber(8)
  void clearMatched() => $_clearField(8);
}

class ModeResult extends $pb.GeneratedMessage {
  factory ModeResult({
    $core.String? session,
    $core.String? mode,
    $core.String? error,
  }) {
    final result = ModeResult._();
    if (session != null) result.session = session;
    if (mode != null) result.mode = mode;
    if (error != null) result.error = error;
    return result;
  }

  ModeResult._();

  factory ModeResult.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ModeResult()..mergeFromBuffer(data, registry);
  factory ModeResult.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ModeResult()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ModeResult',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: ModeResult.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..aOS(2, _omitFieldNames ? '' : 'mode')
    ..aOS(3, _omitFieldNames ? '' : 'error')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModeResult clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModeResult copyWith(void Function(ModeResult) updates) =>
      super.copyWith((message) => updates(message as ModeResult)) as ModeResult;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ModeResult() / ModeResult.new instead')
  static ModeResult create() => ModeResult._();
  static $pb.GeneratedMessage $_createMessage() => ModeResult._();
  @$core.override
  ModeResult createEmptyInstance() => ModeResult._();
  @$core.pragma('dart2js:noInline')
  static ModeResult getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ModeResult>(ModeResult.$_createMessage);
  static ModeResult? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get mode => $_getSZ(1);
  @$pb.TagNumber(2)
  set mode($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMode() => $_has(1);
  @$pb.TagNumber(2)
  void clearMode() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get error => $_getSZ(2);
  @$pb.TagNumber(3)
  set error($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasError() => $_has(2);
  @$pb.TagNumber(3)
  void clearError() => $_clearField(3);
}

/// GET /api/v1/sessions/{id}/screen.
class ScreenSnapshot extends $pb.GeneratedMessage {
  factory ScreenSnapshot({
    $core.String? session,
    $core.String? text,
    $fixnum.Int64? capturedMs,
    $core.String? error,
  }) {
    final result = ScreenSnapshot._();
    if (session != null) result.session = session;
    if (text != null) result.text = text;
    if (capturedMs != null) result.capturedMs = capturedMs;
    if (error != null) result.error = error;
    return result;
  }

  ScreenSnapshot._();

  factory ScreenSnapshot.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ScreenSnapshot()..mergeFromBuffer(data, registry);
  factory ScreenSnapshot.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ScreenSnapshot()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ScreenSnapshot',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: ScreenSnapshot.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..aOS(2, _omitFieldNames ? '' : 'text')
    ..aInt64(3, _omitFieldNames ? '' : 'capturedMs')
    ..aOS(4, _omitFieldNames ? '' : 'error')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ScreenSnapshot clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ScreenSnapshot copyWith(void Function(ScreenSnapshot) updates) =>
      super.copyWith((message) => updates(message as ScreenSnapshot))
          as ScreenSnapshot;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ScreenSnapshot() / ScreenSnapshot.new instead')
  static ScreenSnapshot create() => ScreenSnapshot._();
  static $pb.GeneratedMessage $_createMessage() => ScreenSnapshot._();
  @$core.override
  ScreenSnapshot createEmptyInstance() => ScreenSnapshot._();
  @$core.pragma('dart2js:noInline')
  static ScreenSnapshot getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ScreenSnapshot>(
          ScreenSnapshot.$_createMessage);
  static ScreenSnapshot? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get text => $_getSZ(1);
  @$pb.TagNumber(2)
  set text($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasText() => $_has(1);
  @$pb.TagNumber(2)
  void clearText() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get capturedMs => $_getI64(2);
  @$pb.TagNumber(3)
  set capturedMs($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCapturedMs() => $_has(2);
  @$pb.TagNumber(3)
  void clearCapturedMs() => $_clearField(3);

  /// Why there's no screen: a headless run has no terminal, say.
  @$pb.TagNumber(4)
  $core.String get error => $_getSZ(3);
  @$pb.TagNumber(4)
  set error($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasError() => $_has(3);
  @$pb.TagNumber(4)
  void clearError() => $_clearField(4);
}

class ArtifactList extends $pb.GeneratedMessage {
  factory ArtifactList({
    $core.Iterable<Artifact>? artifacts,
  }) {
    final result = ArtifactList._();
    if (artifacts != null) result.artifacts.addAll(artifacts);
    return result;
  }

  ArtifactList._();

  factory ArtifactList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactList()..mergeFromBuffer(data, registry);
  factory ArtifactList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArtifactList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: ArtifactList.$_createMessage)
    ..pPM<Artifact>(1, _omitFieldNames ? '' : 'artifacts',
        subBuilder: Artifact.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactList copyWith(void Function(ArtifactList) updates) =>
      super.copyWith((message) => updates(message as ArtifactList))
          as ArtifactList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ArtifactList() / ArtifactList.new instead')
  static ArtifactList create() => ArtifactList._();
  static $pb.GeneratedMessage $_createMessage() => ArtifactList._();
  @$core.override
  ArtifactList createEmptyInstance() => ArtifactList._();
  @$core.pragma('dart2js:noInline')
  static ArtifactList getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ArtifactList>(
          ArtifactList.$_createMessage);
  static ArtifactList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Artifact> get artifacts => $_getList(0);
}

/// A resumable upload: POST /api/v1/uploads starts one, PATCH appends at
/// offset, and the last chunk turns it into the artifact.
class Upload extends $pb.GeneratedMessage {
  factory Upload({
    $core.String? id,
    $fixnum.Int64? offset,
    $fixnum.Int64? size,
    Artifact? artifact,
  }) {
    final result = Upload._();
    if (id != null) result.id = id;
    if (offset != null) result.offset = offset;
    if (size != null) result.size = size;
    if (artifact != null) result.artifact = artifact;
    return result;
  }

  Upload._();

  factory Upload.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Upload()..mergeFromBuffer(data, registry);
  factory Upload.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Upload()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Upload',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: Upload.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aInt64(2, _omitFieldNames ? '' : 'offset')
    ..aInt64(3, _omitFieldNames ? '' : 'size')
    ..aOM<Artifact>(4, _omitFieldNames ? '' : 'artifact',
        subBuilder: Artifact.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Upload clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Upload copyWith(void Function(Upload) updates) =>
      super.copyWith((message) => updates(message as Upload)) as Upload;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Upload() / Upload.new instead')
  static Upload create() => Upload._();
  static $pb.GeneratedMessage $_createMessage() => Upload._();
  @$core.override
  Upload createEmptyInstance() => Upload._();
  @$core.pragma('dart2js:noInline')
  static Upload getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Upload>(Upload.$_createMessage);
  static Upload? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get offset => $_getI64(1);
  @$pb.TagNumber(2)
  set offset($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOffset() => $_has(1);
  @$pb.TagNumber(2)
  void clearOffset() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get size => $_getI64(2);
  @$pb.TagNumber(3)
  set size($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSize() => $_has(2);
  @$pb.TagNumber(3)
  void clearSize() => $_clearField(3);

  @$pb.TagNumber(4)
  Artifact get artifact => $_getN(3);
  @$pb.TagNumber(4)
  set artifact(Artifact value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasArtifact() => $_has(3);
  @$pb.TagNumber(4)
  void clearArtifact() => $_clearField(4);
  @$pb.TagNumber(4)
  Artifact ensureArtifact() => $_ensure(3);
}

/// A link that opens the file without a token until expires_ms. url is a
/// path; clients put their hub address in front.
class ArtifactLink extends $pb.GeneratedMessage {
  factory ArtifactLink({
    $core.String? url,
    $fixnum.Int64? expiresMs,
  }) {
    final result = ArtifactLink._();
    if (url != null) result.url = url;
    if (expiresMs != null) result.expiresMs = expiresMs;
    return result;
  }

  ArtifactLink._();

  factory ArtifactLink.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactLink()..mergeFromBuffer(data, registry);
  factory ArtifactLink.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ArtifactLink()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ArtifactLink',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: ArtifactLink.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'url')
    ..aInt64(2, _omitFieldNames ? '' : 'expiresMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactLink clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ArtifactLink copyWith(void Function(ArtifactLink) updates) =>
      super.copyWith((message) => updates(message as ArtifactLink))
          as ArtifactLink;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ArtifactLink() / ArtifactLink.new instead')
  static ArtifactLink create() => ArtifactLink._();
  static $pb.GeneratedMessage $_createMessage() => ArtifactLink._();
  @$core.override
  ArtifactLink createEmptyInstance() => ArtifactLink._();
  @$core.pragma('dart2js:noInline')
  static ArtifactLink getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ArtifactLink>(
          ArtifactLink.$_createMessage);
  static ArtifactLink? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get url => $_getSZ(0);
  @$pb.TagNumber(1)
  set url($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUrl() => $_has(0);
  @$pb.TagNumber(1)
  void clearUrl() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get expiresMs => $_getI64(1);
  @$pb.TagNumber(2)
  set expiresMs($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasExpiresMs() => $_has(1);
  @$pb.TagNumber(2)
  void clearExpiresMs() => $_clearField(2);
}

/// A small site a session made under .tether/pages/<name>/. Its files are
/// artifacts with origin "page" and path "<name>/<file>".
class Page extends $pb.GeneratedMessage {
  factory Page({
    $core.String? session,
    $core.String? name,
    $core.int? files,
    $fixnum.Int64? size,
    $fixnum.Int64? updatedMs,
    $core.String? url,
    $fixnum.Int64? expiresMs,
  }) {
    final result = Page._();
    if (session != null) result.session = session;
    if (name != null) result.name = name;
    if (files != null) result.files = files;
    if (size != null) result.size = size;
    if (updatedMs != null) result.updatedMs = updatedMs;
    if (url != null) result.url = url;
    if (expiresMs != null) result.expiresMs = expiresMs;
    return result;
  }

  Page._();

  factory Page.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Page()..mergeFromBuffer(data, registry);
  factory Page.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Page()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Page',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: Page.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aI(3, _omitFieldNames ? '' : 'files')
    ..aInt64(4, _omitFieldNames ? '' : 'size')
    ..aInt64(5, _omitFieldNames ? '' : 'updatedMs')
    ..aOS(6, _omitFieldNames ? '' : 'url')
    ..aInt64(7, _omitFieldNames ? '' : 'expiresMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Page clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Page copyWith(void Function(Page) updates) =>
      super.copyWith((message) => updates(message as Page)) as Page;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Page() / Page.new instead')
  static Page create() => Page._();
  static $pb.GeneratedMessage $_createMessage() => Page._();
  @$core.override
  Page createEmptyInstance() => Page._();
  @$core.pragma('dart2js:noInline')
  static Page getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Page>(Page.$_createMessage);
  static Page? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get files => $_getIZ(2);
  @$pb.TagNumber(3)
  set files($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFiles() => $_has(2);
  @$pb.TagNumber(3)
  void clearFiles() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get size => $_getI64(3);
  @$pb.TagNumber(4)
  set size($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSize() => $_has(3);
  @$pb.TagNumber(4)
  void clearSize() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get updatedMs => $_getI64(4);
  @$pb.TagNumber(5)
  set updatedMs($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasUpdatedMs() => $_has(4);
  @$pb.TagNumber(5)
  void clearUpdatedMs() => $_clearField(5);

  /// A signed link to its index.html, as a path on the hub.
  @$pb.TagNumber(6)
  $core.String get url => $_getSZ(5);
  @$pb.TagNumber(6)
  set url($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasUrl() => $_has(5);
  @$pb.TagNumber(6)
  void clearUrl() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get expiresMs => $_getI64(6);
  @$pb.TagNumber(7)
  set expiresMs($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasExpiresMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearExpiresMs() => $_clearField(7);
}

/// GET /api/v1/pages?session=
class PageList extends $pb.GeneratedMessage {
  factory PageList({
    $core.Iterable<Page>? pages,
  }) {
    final result = PageList._();
    if (pages != null) result.pages.addAll(pages);
    return result;
  }

  PageList._();

  factory PageList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PageList()..mergeFromBuffer(data, registry);
  factory PageList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PageList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PageList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: PageList.$_createMessage)
    ..pPM<Page>(1, _omitFieldNames ? '' : 'pages',
        subBuilder: Page.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PageList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PageList copyWith(void Function(PageList) updates) =>
      super.copyWith((message) => updates(message as PageList)) as PageList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PageList() / PageList.new instead')
  static PageList create() => PageList._();
  static $pb.GeneratedMessage $_createMessage() => PageList._();
  @$core.override
  PageList createEmptyInstance() => PageList._();
  @$core.pragma('dart2js:noInline')
  static PageList getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PageList>(PageList.$_createMessage);
  static PageList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Page> get pages => $_getList(0);
}

class Chat extends $pb.GeneratedMessage {
  factory Chat({
    $core.String? id,
    $core.String? title,
    $core.bool? titleByUser,
    $fixnum.Int64? createdMs,
    $fixnum.Int64? updatedMs,
    $core.bool? archived,
    ChatTarget? target,
    $core.String? activeSession,
    $core.Iterable<ChatLink>? sessions,
    $core.bool? deleted,
    $core.String? owner,
    $core.Iterable<ChatShare>? shares,
    $core.String? profile,
    $core.String? mode,
    $core.bool? notify,
    $core.bool? notifyAsked,
  }) {
    final result = Chat._();
    if (id != null) result.id = id;
    if (title != null) result.title = title;
    if (titleByUser != null) result.titleByUser = titleByUser;
    if (createdMs != null) result.createdMs = createdMs;
    if (updatedMs != null) result.updatedMs = updatedMs;
    if (archived != null) result.archived = archived;
    if (target != null) result.target = target;
    if (activeSession != null) result.activeSession = activeSession;
    if (sessions != null) result.sessions.addAll(sessions);
    if (deleted != null) result.deleted = deleted;
    if (owner != null) result.owner = owner;
    if (shares != null) result.shares.addAll(shares);
    if (profile != null) result.profile = profile;
    if (mode != null) result.mode = mode;
    if (notify != null) result.notify = notify;
    if (notifyAsked != null) result.notifyAsked = notifyAsked;
    return result;
  }

  Chat._();

  factory Chat.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Chat()..mergeFromBuffer(data, registry);
  factory Chat.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Chat()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Chat',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: Chat.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'title')
    ..aOB(3, _omitFieldNames ? '' : 'titleByUser')
    ..aInt64(4, _omitFieldNames ? '' : 'createdMs')
    ..aInt64(5, _omitFieldNames ? '' : 'updatedMs')
    ..aOB(6, _omitFieldNames ? '' : 'archived')
    ..aOM<ChatTarget>(7, _omitFieldNames ? '' : 'target',
        subBuilder: ChatTarget.$_createMessage)
    ..aOS(8, _omitFieldNames ? '' : 'activeSession')
    ..pPM<ChatLink>(9, _omitFieldNames ? '' : 'sessions',
        subBuilder: ChatLink.$_createMessage)
    ..aOB(10, _omitFieldNames ? '' : 'deleted')
    ..aOS(11, _omitFieldNames ? '' : 'owner')
    ..pPM<ChatShare>(12, _omitFieldNames ? '' : 'shares',
        subBuilder: ChatShare.$_createMessage)
    ..aOS(13, _omitFieldNames ? '' : 'profile')
    ..aOS(14, _omitFieldNames ? '' : 'mode')
    ..aOB(15, _omitFieldNames ? '' : 'notify')
    ..aOB(16, _omitFieldNames ? '' : 'notifyAsked')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Chat clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Chat copyWith(void Function(Chat) updates) =>
      super.copyWith((message) => updates(message as Chat)) as Chat;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Chat() / Chat.new instead')
  static Chat create() => Chat._();
  static $pb.GeneratedMessage $_createMessage() => Chat._();
  @$core.override
  Chat createEmptyInstance() => Chat._();
  @$core.pragma('dart2js:noInline')
  static Chat getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Chat>(Chat.$_createMessage);
  static Chat? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get title => $_getSZ(1);
  @$pb.TagNumber(2)
  set title($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTitle() => $_has(1);
  @$pb.TagNumber(2)
  void clearTitle() => $_clearField(2);

  /// The user named it; title jobs leave it alone.
  @$pb.TagNumber(3)
  $core.bool get titleByUser => $_getBF(2);
  @$pb.TagNumber(3)
  set titleByUser($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTitleByUser() => $_has(2);
  @$pb.TagNumber(3)
  void clearTitleByUser() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get createdMs => $_getI64(3);
  @$pb.TagNumber(4)
  set createdMs($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCreatedMs() => $_has(3);
  @$pb.TagNumber(4)
  void clearCreatedMs() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get updatedMs => $_getI64(4);
  @$pb.TagNumber(5)
  set updatedMs($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasUpdatedMs() => $_has(4);
  @$pb.TagNumber(5)
  void clearUpdatedMs() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.bool get archived => $_getBF(5);
  @$pb.TagNumber(6)
  set archived($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasArchived() => $_has(5);
  @$pb.TagNumber(6)
  void clearArchived() => $_clearField(6);

  @$pb.TagNumber(7)
  ChatTarget get target => $_getN(6);
  @$pb.TagNumber(7)
  set target(ChatTarget value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasTarget() => $_has(6);
  @$pb.TagNumber(7)
  void clearTarget() => $_clearField(7);
  @$pb.TagNumber(7)
  ChatTarget ensureTarget() => $_ensure(6);

  /// Where messages go now.
  @$pb.TagNumber(8)
  $core.String get activeSession => $_getSZ(7);
  @$pb.TagNumber(8)
  set activeSession($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasActiveSession() => $_has(7);
  @$pb.TagNumber(8)
  void clearActiveSession() => $_clearField(8);

  /// Oldest first, the active one included.
  @$pb.TagNumber(9)
  $pb.PbList<ChatLink> get sessions => $_getList(8);

  /// Sent once when the chat is deleted, so clients drop it. Its sessions stay.
  @$pb.TagNumber(10)
  $core.bool get deleted => $_getBF(9);
  @$pb.TagNumber(10)
  set deleted($core.bool value) => $_setBool(9, value);
  @$pb.TagNumber(10)
  $core.bool hasDeleted() => $_has(9);
  @$pb.TagNumber(10)
  void clearDeleted() => $_clearField(10);

  /// The user whose chat it is, and who it is shared with (the owner sees
  /// the shares; others see only their own).
  @$pb.TagNumber(11)
  $core.String get owner => $_getSZ(10);
  @$pb.TagNumber(11)
  set owner($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasOwner() => $_has(10);
  @$pb.TagNumber(11)
  void clearOwner() => $_clearField(11);

  @$pb.TagNumber(12)
  $pb.PbList<ChatShare> get shares => $_getList(11);

  /// The core profile and role of the chat's lead session.
  @$pb.TagNumber(13)
  $core.String get profile => $_getSZ(12);
  @$pb.TagNumber(13)
  set profile($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasProfile() => $_has(12);
  @$pb.TagNumber(13)
  void clearProfile() => $_clearField(13);

  /// "main" or "subagent"; the hub keeps clients from forking a lead.
  @$pb.TagNumber(14)
  $core.String get mode => $_getSZ(13);
  @$pb.TagNumber(14)
  set mode($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasMode() => $_has(13);
  @$pb.TagNumber(14)
  void clearMode() => $_clearField(14);

  /// Whether this chat's finished turns notify the owner. Unset until someone
  /// decides: the hub asks once, in the chat, after its first finished turn.
  /// Approvals and questions notify either way.
  @$pb.TagNumber(15)
  $core.bool get notify => $_getBF(14);
  @$pb.TagNumber(15)
  set notify($core.bool value) => $_setBool(14, value);
  @$pb.TagNumber(15)
  $core.bool hasNotify() => $_has(14);
  @$pb.TagNumber(15)
  void clearNotify() => $_clearField(15);

  /// The hub has already asked whether to turn notifications on.
  @$pb.TagNumber(16)
  $core.bool get notifyAsked => $_getBF(15);
  @$pb.TagNumber(16)
  set notifyAsked($core.bool value) => $_setBool(15, value);
  @$pb.TagNumber(16)
  $core.bool hasNotifyAsked() => $_has(15);
  @$pb.TagNumber(16)
  void clearNotifyAsked() => $_clearField(16);
}

/// Where a chat's work runs.
class ChatTarget extends $pb.GeneratedMessage {
  factory ChatTarget({
    $core.String? mode,
    $core.String? node,
    $core.String? cwd,
    $core.String? state,
    $core.String? reason,
    $core.bool? scratch,
  }) {
    final result = ChatTarget._();
    if (mode != null) result.mode = mode;
    if (node != null) result.node = node;
    if (cwd != null) result.cwd = cwd;
    if (state != null) result.state = state;
    if (reason != null) result.reason = reason;
    if (scratch != null) result.scratch = scratch;
    return result;
  }

  ChatTarget._();

  factory ChatTarget.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChatTarget()..mergeFromBuffer(data, registry);
  factory ChatTarget.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChatTarget()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ChatTarget',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: ChatTarget.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'mode')
    ..aOS(2, _omitFieldNames ? '' : 'node')
    ..aOS(3, _omitFieldNames ? '' : 'cwd')
    ..aOS(4, _omitFieldNames ? '' : 'state')
    ..aOS(5, _omitFieldNames ? '' : 'reason')
    ..aOB(6, _omitFieldNames ? '' : 'scratch')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChatTarget clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChatTarget copyWith(void Function(ChatTarget) updates) =>
      super.copyWith((message) => updates(message as ChatTarget)) as ChatTarget;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ChatTarget() / ChatTarget.new instead')
  static ChatTarget create() => ChatTarget._();
  static $pb.GeneratedMessage $_createMessage() => ChatTarget._();
  @$core.override
  ChatTarget createEmptyInstance() => ChatTarget._();
  @$core.pragma('dart2js:noInline')
  static ChatTarget getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ChatTarget>(ChatTarget.$_createMessage);
  static ChatTarget? _defaultInstance;

  /// "auto": the hub picked it from the prompt and recent work; "manual":
  /// the user picked it; "claude": Claude works it out in a scratch folder.
  @$pb.TagNumber(1)
  $core.String get mode => $_getSZ(0);
  @$pb.TagNumber(1)
  set mode($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMode() => $_has(0);
  @$pb.TagNumber(1)
  void clearMode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get node => $_getSZ(1);
  @$pb.TagNumber(2)
  set node($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNode() => $_has(1);
  @$pb.TagNumber(2)
  void clearNode() => $_clearField(2);

  /// Empty with node set: the node's home folder.
  @$pb.TagNumber(3)
  $core.String get cwd => $_getSZ(2);
  @$pb.TagNumber(3)
  set cwd($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCwd() => $_has(2);
  @$pb.TagNumber(3)
  void clearCwd() => $_clearField(3);

  /// "resolved", or "detecting" while Claude is still working it out.
  @$pb.TagNumber(4)
  $core.String get state => $_getSZ(3);
  @$pb.TagNumber(4)
  set state($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasState() => $_has(3);
  @$pb.TagNumber(4)
  void clearState() => $_clearField(4);

  /// Why it was picked, for the UI: "matched “tether”", "picked by you"...
  @$pb.TagNumber(5)
  $core.String get reason => $_getSZ(4);
  @$pb.TagNumber(5)
  set reason($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasReason() => $_has(4);
  @$pb.TagNumber(5)
  void clearReason() => $_clearField(5);

  /// A fresh scratch folder on the hub's machine.
  @$pb.TagNumber(6)
  $core.bool get scratch => $_getBF(5);
  @$pb.TagNumber(6)
  set scratch($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasScratch() => $_has(5);
  @$pb.TagNumber(6)
  void clearScratch() => $_clearField(6);
}

class ChatLink extends $pb.GeneratedMessage {
  factory ChatLink({
    $core.String? session,
    $core.String? role,
    $fixnum.Int64? linkedMs,
  }) {
    final result = ChatLink._();
    if (session != null) result.session = session;
    if (role != null) result.role = role;
    if (linkedMs != null) result.linkedMs = linkedMs;
    return result;
  }

  ChatLink._();

  factory ChatLink.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChatLink()..mergeFromBuffer(data, registry);
  factory ChatLink.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChatLink()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ChatLink',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: ChatLink.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..aOS(2, _omitFieldNames ? '' : 'role')
    ..aInt64(3, _omitFieldNames ? '' : 'linkedMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChatLink clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChatLink copyWith(void Function(ChatLink) updates) =>
      super.copyWith((message) => updates(message as ChatLink)) as ChatLink;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ChatLink() / ChatLink.new instead')
  static ChatLink create() => ChatLink._();
  static $pb.GeneratedMessage $_createMessage() => ChatLink._();
  @$core.override
  ChatLink createEmptyInstance() => ChatLink._();
  @$core.pragma('dart2js:noInline')
  static ChatLink getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ChatLink>(ChatLink.$_createMessage);
  static ChatLink? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);

  /// "main", "moved" (continued in another folder), "fork", "started" (by
  /// Claude, through the hub), "linked" (added by hand).
  @$pb.TagNumber(2)
  $core.String get role => $_getSZ(1);
  @$pb.TagNumber(2)
  set role($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRole() => $_has(1);
  @$pb.TagNumber(2)
  void clearRole() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get linkedMs => $_getI64(2);
  @$pb.TagNumber(3)
  set linkedMs($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLinkedMs() => $_has(2);
  @$pb.TagNumber(3)
  void clearLinkedMs() => $_clearField(3);
}

/// POST /api/v1/chats. Starts the chat's first session, or adopts an
/// existing one when session is set.
class CreateChat extends $pb.GeneratedMessage {
  factory CreateChat({
    $core.String? prompt,
    ChatTarget? target,
    $core.Iterable<$core.String>? attachments,
    $core.String? model,
    $core.String? permissionMode,
    $core.String? title,
    $core.String? session,
    $core.String? clientId,
    $core.String? profile,
    $core.String? mode,
    $core.String? capability,
  }) {
    final result = CreateChat._();
    if (prompt != null) result.prompt = prompt;
    if (target != null) result.target = target;
    if (attachments != null) result.attachments.addAll(attachments);
    if (model != null) result.model = model;
    if (permissionMode != null) result.permissionMode = permissionMode;
    if (title != null) result.title = title;
    if (session != null) result.session = session;
    if (clientId != null) result.clientId = clientId;
    if (profile != null) result.profile = profile;
    if (mode != null) result.mode = mode;
    if (capability != null) result.capability = capability;
    return result;
  }

  CreateChat._();

  factory CreateChat.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateChat()..mergeFromBuffer(data, registry);
  factory CreateChat.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateChat()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateChat',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: CreateChat.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'prompt')
    ..aOM<ChatTarget>(2, _omitFieldNames ? '' : 'target',
        subBuilder: ChatTarget.$_createMessage)
    ..pPS(3, _omitFieldNames ? '' : 'attachments')
    ..aOS(4, _omitFieldNames ? '' : 'model')
    ..aOS(5, _omitFieldNames ? '' : 'permissionMode')
    ..aOS(6, _omitFieldNames ? '' : 'title')
    ..aOS(7, _omitFieldNames ? '' : 'session')
    ..aOS(8, _omitFieldNames ? '' : 'clientId')
    ..aOS(9, _omitFieldNames ? '' : 'profile')
    ..aOS(10, _omitFieldNames ? '' : 'mode')
    ..aOS(11, _omitFieldNames ? '' : 'capability')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateChat clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateChat copyWith(void Function(CreateChat) updates) =>
      super.copyWith((message) => updates(message as CreateChat)) as CreateChat;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CreateChat() / CreateChat.new instead')
  static CreateChat create() => CreateChat._();
  static $pb.GeneratedMessage $_createMessage() => CreateChat._();
  @$core.override
  CreateChat createEmptyInstance() => CreateChat._();
  @$core.pragma('dart2js:noInline')
  static CreateChat getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateChat>(CreateChat.$_createMessage);
  static CreateChat? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get prompt => $_getSZ(0);
  @$pb.TagNumber(1)
  set prompt($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPrompt() => $_has(0);
  @$pb.TagNumber(1)
  void clearPrompt() => $_clearField(1);

  /// Unset or mode "auto": the hub picks; it falls back to "claude".
  @$pb.TagNumber(2)
  ChatTarget get target => $_getN(1);
  @$pb.TagNumber(2)
  set target(ChatTarget value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasTarget() => $_has(1);
  @$pb.TagNumber(2)
  void clearTarget() => $_clearField(2);
  @$pb.TagNumber(2)
  ChatTarget ensureTarget() => $_ensure(1);

  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get attachments => $_getList(2);

  @$pb.TagNumber(4)
  $core.String get model => $_getSZ(3);
  @$pb.TagNumber(4)
  set model($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasModel() => $_has(3);
  @$pb.TagNumber(4)
  void clearModel() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get permissionMode => $_getSZ(4);
  @$pb.TagNumber(5)
  set permissionMode($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasPermissionMode() => $_has(4);
  @$pb.TagNumber(5)
  void clearPermissionMode() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get title => $_getSZ(5);
  @$pb.TagNumber(6)
  set title($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTitle() => $_has(5);
  @$pb.TagNumber(6)
  void clearTitle() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get session => $_getSZ(6);
  @$pb.TagNumber(7)
  set session($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSession() => $_has(6);
  @$pb.TagNumber(7)
  void clearSession() => $_clearField(7);

  /// Made by the client; stamped on the first message like SendMessage's.
  @$pb.TagNumber(8)
  $core.String get clientId => $_getSZ(7);
  @$pb.TagNumber(8)
  set clientId($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasClientId() => $_has(7);
  @$pb.TagNumber(8)
  void clearClientId() => $_clearField(8);

  /// Core profile and chat mode; empty profile uses the main default.
  @$pb.TagNumber(9)
  $core.String get profile => $_getSZ(8);
  @$pb.TagNumber(9)
  set profile($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasProfile() => $_has(8);
  @$pb.TagNumber(9)
  void clearProfile() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get mode => $_getSZ(9);
  @$pb.TagNumber(10)
  set mode($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasMode() => $_has(9);
  @$pb.TagNumber(10)
  void clearMode() => $_clearField(10);

  /// What the first session needs from a model; core uses it to rank free tiers.
  @$pb.TagNumber(11)
  $core.String get capability => $_getSZ(10);
  @$pb.TagNumber(11)
  set capability($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasCapability() => $_has(10);
  @$pb.TagNumber(11)
  void clearCapability() => $_clearField(11);
}

/// PATCH /api/v1/chats/{id}. Unset fields stay as they are.
class UpdateChat extends $pb.GeneratedMessage {
  factory UpdateChat({
    $core.String? title,
    $core.bool? archived,
    $core.bool? notify,
  }) {
    final result = UpdateChat._();
    if (title != null) result.title = title;
    if (archived != null) result.archived = archived;
    if (notify != null) result.notify = notify;
    return result;
  }

  UpdateChat._();

  factory UpdateChat.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateChat()..mergeFromBuffer(data, registry);
  factory UpdateChat.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateChat()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateChat',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: UpdateChat.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'title')
    ..aOB(2, _omitFieldNames ? '' : 'archived')
    ..aOB(3, _omitFieldNames ? '' : 'notify')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateChat clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateChat copyWith(void Function(UpdateChat) updates) =>
      super.copyWith((message) => updates(message as UpdateChat)) as UpdateChat;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UpdateChat() / UpdateChat.new instead')
  static UpdateChat create() => UpdateChat._();
  static $pb.GeneratedMessage $_createMessage() => UpdateChat._();
  @$core.override
  UpdateChat createEmptyInstance() => UpdateChat._();
  @$core.pragma('dart2js:noInline')
  static UpdateChat getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateChat>(UpdateChat.$_createMessage);
  static UpdateChat? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get title => $_getSZ(0);
  @$pb.TagNumber(1)
  set title($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTitle() => $_has(0);
  @$pb.TagNumber(1)
  void clearTitle() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get archived => $_getBF(1);
  @$pb.TagNumber(2)
  set archived($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasArchived() => $_has(1);
  @$pb.TagNumber(2)
  void clearArchived() => $_clearField(2);

  /// Turn finished-turn notifications for the chat on or off.
  @$pb.TagNumber(3)
  $core.bool get notify => $_getBF(2);
  @$pb.TagNumber(3)
  set notify($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasNotify() => $_has(2);
  @$pb.TagNumber(3)
  void clearNotify() => $_clearField(3);
}

/// POST /api/v1/chats/{id}/target: change where the chat works. With move,
/// a new session starts there carrying the conversation so far and becomes
/// the active one; without it only the target is recorded.
class SetChatTarget extends $pb.GeneratedMessage {
  factory SetChatTarget({
    ChatTarget? target,
    $core.bool? move,
    $core.String? text,
  }) {
    final result = SetChatTarget._();
    if (target != null) result.target = target;
    if (move != null) result.move = move;
    if (text != null) result.text = text;
    return result;
  }

  SetChatTarget._();

  factory SetChatTarget.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetChatTarget()..mergeFromBuffer(data, registry);
  factory SetChatTarget.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SetChatTarget()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetChatTarget',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: SetChatTarget.$_createMessage)
    ..aOM<ChatTarget>(1, _omitFieldNames ? '' : 'target',
        subBuilder: ChatTarget.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'move')
    ..aOS(3, _omitFieldNames ? '' : 'text')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetChatTarget clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetChatTarget copyWith(void Function(SetChatTarget) updates) =>
      super.copyWith((message) => updates(message as SetChatTarget))
          as SetChatTarget;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SetChatTarget() / SetChatTarget.new instead')
  static SetChatTarget create() => SetChatTarget._();
  static $pb.GeneratedMessage $_createMessage() => SetChatTarget._();
  @$core.override
  SetChatTarget createEmptyInstance() => SetChatTarget._();
  @$core.pragma('dart2js:noInline')
  static SetChatTarget getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SetChatTarget>(
          SetChatTarget.$_createMessage);
  static SetChatTarget? _defaultInstance;

  @$pb.TagNumber(1)
  ChatTarget get target => $_getN(0);
  @$pb.TagNumber(1)
  set target(ChatTarget value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTarget() => $_has(0);
  @$pb.TagNumber(1)
  void clearTarget() => $_clearField(1);
  @$pb.TagNumber(1)
  ChatTarget ensureTarget() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.bool get move => $_getBF(1);
  @$pb.TagNumber(2)
  set move($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMove() => $_has(1);
  @$pb.TagNumber(2)
  void clearMove() => $_clearField(2);

  /// The first message for the moved session; defaults to carrying on.
  @$pb.TagNumber(3)
  $core.String get text => $_getSZ(2);
  @$pb.TagNumber(3)
  set text($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasText() => $_has(2);
  @$pb.TagNumber(3)
  void clearText() => $_clearField(3);
}

/// POST /api/v1/chats/{id}/links
class LinkSession extends $pb.GeneratedMessage {
  factory LinkSession({
    $core.String? session,
    $core.String? role,
    $core.bool? unlink,
  }) {
    final result = LinkSession._();
    if (session != null) result.session = session;
    if (role != null) result.role = role;
    if (unlink != null) result.unlink = unlink;
    return result;
  }

  LinkSession._();

  factory LinkSession.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LinkSession()..mergeFromBuffer(data, registry);
  factory LinkSession.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      LinkSession()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LinkSession',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: LinkSession.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..aOS(2, _omitFieldNames ? '' : 'role')
    ..aOB(3, _omitFieldNames ? '' : 'unlink')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LinkSession clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LinkSession copyWith(void Function(LinkSession) updates) =>
      super.copyWith((message) => updates(message as LinkSession))
          as LinkSession;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use LinkSession() / LinkSession.new instead')
  static LinkSession create() => LinkSession._();
  static $pb.GeneratedMessage $_createMessage() => LinkSession._();
  @$core.override
  LinkSession createEmptyInstance() => LinkSession._();
  @$core.pragma('dart2js:noInline')
  static LinkSession getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LinkSession>(
          LinkSession.$_createMessage);
  static LinkSession? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get role => $_getSZ(1);
  @$pb.TagNumber(2)
  set role($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRole() => $_has(1);
  @$pb.TagNumber(2)
  void clearRole() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get unlink => $_getBF(2);
  @$pb.TagNumber(3)
  set unlink($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUnlink() => $_has(2);
  @$pb.TagNumber(3)
  void clearUnlink() => $_clearField(3);
}

class ChatList extends $pb.GeneratedMessage {
  factory ChatList({
    $core.Iterable<Chat>? chats,
  }) {
    final result = ChatList._();
    if (chats != null) result.chats.addAll(chats);
    return result;
  }

  ChatList._();

  factory ChatList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChatList()..mergeFromBuffer(data, registry);
  factory ChatList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChatList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ChatList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: ChatList.$_createMessage)
    ..pPM<Chat>(1, _omitFieldNames ? '' : 'chats',
        subBuilder: Chat.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChatList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChatList copyWith(void Function(ChatList) updates) =>
      super.copyWith((message) => updates(message as ChatList)) as ChatList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ChatList() / ChatList.new instead')
  static ChatList create() => ChatList._();
  static $pb.GeneratedMessage $_createMessage() => ChatList._();
  @$core.override
  ChatList createEmptyInstance() => ChatList._();
  @$core.pragma('dart2js:noInline')
  static ChatList getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ChatList>(ChatList.$_createMessage);
  static ChatList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Chat> get chats => $_getList(0);
}

/// One message of a chat's stored context.
class ChatMessage extends $pb.GeneratedMessage {
  factory ChatMessage({
    $core.String? session,
    $core.String? itemId,
    $core.String? role,
    $core.String? text,
    $fixnum.Int64? tsMs,
  }) {
    final result = ChatMessage._();
    if (session != null) result.session = session;
    if (itemId != null) result.itemId = itemId;
    if (role != null) result.role = role;
    if (text != null) result.text = text;
    if (tsMs != null) result.tsMs = tsMs;
    return result;
  }

  ChatMessage._();

  factory ChatMessage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChatMessage()..mergeFromBuffer(data, registry);
  factory ChatMessage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChatMessage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ChatMessage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: ChatMessage.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..aOS(2, _omitFieldNames ? '' : 'itemId')
    ..aOS(3, _omitFieldNames ? '' : 'role')
    ..aOS(4, _omitFieldNames ? '' : 'text')
    ..aInt64(5, _omitFieldNames ? '' : 'tsMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChatMessage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChatMessage copyWith(void Function(ChatMessage) updates) =>
      super.copyWith((message) => updates(message as ChatMessage))
          as ChatMessage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ChatMessage() / ChatMessage.new instead')
  static ChatMessage create() => ChatMessage._();
  static $pb.GeneratedMessage $_createMessage() => ChatMessage._();
  @$core.override
  ChatMessage createEmptyInstance() => ChatMessage._();
  @$core.pragma('dart2js:noInline')
  static ChatMessage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ChatMessage>(
          ChatMessage.$_createMessage);
  static ChatMessage? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get itemId => $_getSZ(1);
  @$pb.TagNumber(2)
  set itemId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasItemId() => $_has(1);
  @$pb.TagNumber(2)
  void clearItemId() => $_clearField(2);

  /// "user" or "assistant".
  @$pb.TagNumber(3)
  $core.String get role => $_getSZ(2);
  @$pb.TagNumber(3)
  set role($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRole() => $_has(2);
  @$pb.TagNumber(3)
  void clearRole() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get text => $_getSZ(3);
  @$pb.TagNumber(4)
  set text($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasText() => $_has(3);
  @$pb.TagNumber(4)
  void clearText() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get tsMs => $_getI64(4);
  @$pb.TagNumber(5)
  set tsMs($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasTsMs() => $_has(4);
  @$pb.TagNumber(5)
  void clearTsMs() => $_clearField(5);
}

/// Output of a post-processing job, by kind ("title", "summary"...).
class ChatNote extends $pb.GeneratedMessage {
  factory ChatNote({
    $core.String? kind,
    $core.String? value,
    $fixnum.Int64? updatedMs,
  }) {
    final result = ChatNote._();
    if (kind != null) result.kind = kind;
    if (value != null) result.value = value;
    if (updatedMs != null) result.updatedMs = updatedMs;
    return result;
  }

  ChatNote._();

  factory ChatNote.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChatNote()..mergeFromBuffer(data, registry);
  factory ChatNote.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChatNote()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ChatNote',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: ChatNote.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'kind')
    ..aOS(2, _omitFieldNames ? '' : 'value')
    ..aInt64(3, _omitFieldNames ? '' : 'updatedMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChatNote clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChatNote copyWith(void Function(ChatNote) updates) =>
      super.copyWith((message) => updates(message as ChatNote)) as ChatNote;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ChatNote() / ChatNote.new instead')
  static ChatNote create() => ChatNote._();
  static $pb.GeneratedMessage $_createMessage() => ChatNote._();
  @$core.override
  ChatNote createEmptyInstance() => ChatNote._();
  @$core.pragma('dart2js:noInline')
  static ChatNote getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ChatNote>(ChatNote.$_createMessage);
  static ChatNote? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get kind => $_getSZ(0);
  @$pb.TagNumber(1)
  set kind($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearKind() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get value => $_getSZ(1);
  @$pb.TagNumber(2)
  set value($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasValue() => $_has(1);
  @$pb.TagNumber(2)
  void clearValue() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get updatedMs => $_getI64(2);
  @$pb.TagNumber(3)
  set updatedMs($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUpdatedMs() => $_has(2);
  @$pb.TagNumber(3)
  void clearUpdatedMs() => $_clearField(3);
}

/// GET /api/v1/chats/{id}/context: everything said in the chat, across its
/// sessions, kept even after a session is gone.
class ChatContext extends $pb.GeneratedMessage {
  factory ChatContext({
    Chat? chat,
    $core.Iterable<ChatMessage>? messages,
    $core.Iterable<ChatNote>? notes,
  }) {
    final result = ChatContext._();
    if (chat != null) result.chat = chat;
    if (messages != null) result.messages.addAll(messages);
    if (notes != null) result.notes.addAll(notes);
    return result;
  }

  ChatContext._();

  factory ChatContext.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChatContext()..mergeFromBuffer(data, registry);
  factory ChatContext.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ChatContext()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ChatContext',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: ChatContext.$_createMessage)
    ..aOM<Chat>(1, _omitFieldNames ? '' : 'chat',
        subBuilder: Chat.$_createMessage)
    ..pPM<ChatMessage>(2, _omitFieldNames ? '' : 'messages',
        subBuilder: ChatMessage.$_createMessage)
    ..pPM<ChatNote>(3, _omitFieldNames ? '' : 'notes',
        subBuilder: ChatNote.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChatContext clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChatContext copyWith(void Function(ChatContext) updates) =>
      super.copyWith((message) => updates(message as ChatContext))
          as ChatContext;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ChatContext() / ChatContext.new instead')
  static ChatContext create() => ChatContext._();
  static $pb.GeneratedMessage $_createMessage() => ChatContext._();
  @$core.override
  ChatContext createEmptyInstance() => ChatContext._();
  @$core.pragma('dart2js:noInline')
  static ChatContext getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ChatContext>(
          ChatContext.$_createMessage);
  static ChatContext? _defaultInstance;

  @$pb.TagNumber(1)
  Chat get chat => $_getN(0);
  @$pb.TagNumber(1)
  set chat(Chat value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasChat() => $_has(0);
  @$pb.TagNumber(1)
  void clearChat() => $_clearField(1);
  @$pb.TagNumber(1)
  Chat ensureChat() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<ChatMessage> get messages => $_getList(1);

  @$pb.TagNumber(3)
  $pb.PbList<ChatNote> get notes => $_getList(2);
}

/// A place a chat could run, best first.
class TargetCandidate extends $pb.GeneratedMessage {
  factory TargetCandidate({
    $core.String? node,
    $core.String? cwd,
    $core.String? label,
    $core.bool? online,
    $core.double? score,
    $core.String? reason,
    $fixnum.Int64? lastUsedMs,
    $core.int? uses,
  }) {
    final result = TargetCandidate._();
    if (node != null) result.node = node;
    if (cwd != null) result.cwd = cwd;
    if (label != null) result.label = label;
    if (online != null) result.online = online;
    if (score != null) result.score = score;
    if (reason != null) result.reason = reason;
    if (lastUsedMs != null) result.lastUsedMs = lastUsedMs;
    if (uses != null) result.uses = uses;
    return result;
  }

  TargetCandidate._();

  factory TargetCandidate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TargetCandidate()..mergeFromBuffer(data, registry);
  factory TargetCandidate.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TargetCandidate()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TargetCandidate',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: TargetCandidate.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'node')
    ..aOS(2, _omitFieldNames ? '' : 'cwd')
    ..aOS(3, _omitFieldNames ? '' : 'label')
    ..aOB(4, _omitFieldNames ? '' : 'online')
    ..aD(5, _omitFieldNames ? '' : 'score')
    ..aOS(6, _omitFieldNames ? '' : 'reason')
    ..aInt64(7, _omitFieldNames ? '' : 'lastUsedMs')
    ..aI(8, _omitFieldNames ? '' : 'uses')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TargetCandidate clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TargetCandidate copyWith(void Function(TargetCandidate) updates) =>
      super.copyWith((message) => updates(message as TargetCandidate))
          as TargetCandidate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TargetCandidate() / TargetCandidate.new instead')
  static TargetCandidate create() => TargetCandidate._();
  static $pb.GeneratedMessage $_createMessage() => TargetCandidate._();
  @$core.override
  TargetCandidate createEmptyInstance() => TargetCandidate._();
  @$core.pragma('dart2js:noInline')
  static TargetCandidate getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TargetCandidate>(
          TargetCandidate.$_createMessage);
  static TargetCandidate? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get node => $_getSZ(0);
  @$pb.TagNumber(1)
  set node($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNode() => $_has(0);
  @$pb.TagNumber(1)
  void clearNode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get cwd => $_getSZ(1);
  @$pb.TagNumber(2)
  set cwd($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCwd() => $_has(1);
  @$pb.TagNumber(2)
  void clearCwd() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get label => $_getSZ(2);
  @$pb.TagNumber(3)
  set label($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLabel() => $_has(2);
  @$pb.TagNumber(3)
  void clearLabel() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get online => $_getBF(3);
  @$pb.TagNumber(4)
  set online($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasOnline() => $_has(3);
  @$pb.TagNumber(4)
  void clearOnline() => $_clearField(4);

  /// Higher is better; 0 means no clue from the prompt.
  @$pb.TagNumber(5)
  $core.double get score => $_getN(4);
  @$pb.TagNumber(5)
  set score($core.double value) => $_setDouble(4, value);
  @$pb.TagNumber(5)
  $core.bool hasScore() => $_has(4);
  @$pb.TagNumber(5)
  void clearScore() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get reason => $_getSZ(5);
  @$pb.TagNumber(6)
  set reason($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasReason() => $_has(5);
  @$pb.TagNumber(6)
  void clearReason() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get lastUsedMs => $_getI64(6);
  @$pb.TagNumber(7)
  set lastUsedMs($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasLastUsedMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearLastUsedMs() => $_clearField(7);

  /// Sessions that ran in this folder.
  @$pb.TagNumber(8)
  $core.int get uses => $_getIZ(7);
  @$pb.TagNumber(8)
  set uses($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasUses() => $_has(7);
  @$pb.TagNumber(8)
  void clearUses() => $_clearField(8);
}

/// GET /api/v1/targets?prompt=
class TargetSuggestions extends $pb.GeneratedMessage {
  factory TargetSuggestions({
    $core.Iterable<TargetCandidate>? candidates,
    TargetCandidate? pick,
  }) {
    final result = TargetSuggestions._();
    if (candidates != null) result.candidates.addAll(candidates);
    if (pick != null) result.pick = pick;
    return result;
  }

  TargetSuggestions._();

  factory TargetSuggestions.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TargetSuggestions()..mergeFromBuffer(data, registry);
  factory TargetSuggestions.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      TargetSuggestions()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TargetSuggestions',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: TargetSuggestions.$_createMessage)
    ..pPM<TargetCandidate>(1, _omitFieldNames ? '' : 'candidates',
        subBuilder: TargetCandidate.$_createMessage)
    ..aOM<TargetCandidate>(2, _omitFieldNames ? '' : 'pick',
        subBuilder: TargetCandidate.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TargetSuggestions clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TargetSuggestions copyWith(void Function(TargetSuggestions) updates) =>
      super.copyWith((message) => updates(message as TargetSuggestions))
          as TargetSuggestions;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use TargetSuggestions() / TargetSuggestions.new instead')
  static TargetSuggestions create() => TargetSuggestions._();
  static $pb.GeneratedMessage $_createMessage() => TargetSuggestions._();
  @$core.override
  TargetSuggestions createEmptyInstance() => TargetSuggestions._();
  @$core.pragma('dart2js:noInline')
  static TargetSuggestions getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TargetSuggestions>(
          TargetSuggestions.$_createMessage);
  static TargetSuggestions? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<TargetCandidate> get candidates => $_getList(0);

  /// What auto would pick now; unset when it would hand over to Claude.
  @$pb.TagNumber(2)
  TargetCandidate get pick => $_getN(1);
  @$pb.TagNumber(2)
  set pick(TargetCandidate value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasPick() => $_has(1);
  @$pb.TagNumber(2)
  void clearPick() => $_clearField(2);
  @$pb.TagNumber(2)
  TargetCandidate ensurePick() => $_ensure(1);
}

class UpdateAsset extends $pb.GeneratedMessage {
  factory UpdateAsset({
    $core.String? name,
    $core.String? url,
    $core.String? sha256,
    $fixnum.Int64? size,
  }) {
    final result = UpdateAsset._();
    if (name != null) result.name = name;
    if (url != null) result.url = url;
    if (sha256 != null) result.sha256 = sha256;
    if (size != null) result.size = size;
    return result;
  }

  UpdateAsset._();

  factory UpdateAsset.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateAsset()..mergeFromBuffer(data, registry);
  factory UpdateAsset.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateAsset()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateAsset',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: UpdateAsset.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'url')
    ..aOS(3, _omitFieldNames ? '' : 'sha256')
    ..aInt64(4, _omitFieldNames ? '' : 'size')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateAsset clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateAsset copyWith(void Function(UpdateAsset) updates) =>
      super.copyWith((message) => updates(message as UpdateAsset))
          as UpdateAsset;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UpdateAsset() / UpdateAsset.new instead')
  static UpdateAsset create() => UpdateAsset._();
  static $pb.GeneratedMessage $_createMessage() => UpdateAsset._();
  @$core.override
  UpdateAsset createEmptyInstance() => UpdateAsset._();
  @$core.pragma('dart2js:noInline')
  static UpdateAsset getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpdateAsset>(
          UpdateAsset.$_createMessage);
  static UpdateAsset? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  /// From the hub: a path on it (/api/v1/updates/files/...). In latest.json
  /// as published: the GitHub release download URL.
  @$pb.TagNumber(2)
  $core.String get url => $_getSZ(1);
  @$pb.TagNumber(2)
  set url($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUrl() => $_has(1);
  @$pb.TagNumber(2)
  void clearUrl() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get sha256 => $_getSZ(2);
  @$pb.TagNumber(3)
  set sha256($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSha256() => $_has(2);
  @$pb.TagNumber(3)
  void clearSha256() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get size => $_getI64(3);
  @$pb.TagNumber(4)
  set size($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSize() => $_has(3);
  @$pb.TagNumber(4)
  void clearSize() => $_clearField(4);
}

class UpdateManifest extends $pb.GeneratedMessage {
  factory UpdateManifest({
    $core.String? version,
    $core.String? notes,
    $core.String? published,
    $core.String? minSupported,
    $core.Iterable<$core.MapEntry<$core.String, UpdateAsset>>? platforms,
    $core.String? track,
    $core.String? minAppVersion,
    $core.String? minCoreVersion,
  }) {
    final result = UpdateManifest._();
    if (version != null) result.version = version;
    if (notes != null) result.notes = notes;
    if (published != null) result.published = published;
    if (minSupported != null) result.minSupported = minSupported;
    if (platforms != null) result.platforms.addEntries(platforms);
    if (track != null) result.track = track;
    if (minAppVersion != null) result.minAppVersion = minAppVersion;
    if (minCoreVersion != null) result.minCoreVersion = minCoreVersion;
    return result;
  }

  UpdateManifest._();

  factory UpdateManifest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateManifest()..mergeFromBuffer(data, registry);
  factory UpdateManifest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      UpdateManifest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateManifest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: UpdateManifest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'version')
    ..aOS(2, _omitFieldNames ? '' : 'notes')
    ..aOS(3, _omitFieldNames ? '' : 'published')
    ..aOS(4, _omitFieldNames ? '' : 'minSupported')
    ..m<$core.String, UpdateAsset>(5, _omitFieldNames ? '' : 'platforms',
        entryClassName: 'UpdateManifest.PlatformsEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OM,
        valueCreator: UpdateAsset.$_createMessage,
        valueDefaultOrMaker: UpdateAsset.getDefault,
        packageName: const $pb.PackageName('tether.v1'))
    ..aOS(6, _omitFieldNames ? '' : 'track')
    ..aOS(7, _omitFieldNames ? '' : 'minAppVersion')
    ..aOS(8, _omitFieldNames ? '' : 'minCoreVersion')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateManifest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateManifest copyWith(void Function(UpdateManifest) updates) =>
      super.copyWith((message) => updates(message as UpdateManifest))
          as UpdateManifest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use UpdateManifest() / UpdateManifest.new instead')
  static UpdateManifest create() => UpdateManifest._();
  static $pb.GeneratedMessage $_createMessage() => UpdateManifest._();
  @$core.override
  UpdateManifest createEmptyInstance() => UpdateManifest._();
  @$core.pragma('dart2js:noInline')
  static UpdateManifest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpdateManifest>(
          UpdateManifest.$_createMessage);
  static UpdateManifest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get version => $_getSZ(0);
  @$pb.TagNumber(1)
  set version($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasVersion() => $_has(0);
  @$pb.TagNumber(1)
  void clearVersion() => $_clearField(1);

  /// Markdown.
  @$pb.TagNumber(2)
  $core.String get notes => $_getSZ(1);
  @$pb.TagNumber(2)
  set notes($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNotes() => $_has(1);
  @$pb.TagNumber(2)
  void clearNotes() => $_clearField(2);

  /// RFC 3339.
  @$pb.TagNumber(3)
  $core.String get published => $_getSZ(2);
  @$pb.TagNumber(3)
  set published($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPublished() => $_has(2);
  @$pb.TagNumber(3)
  void clearPublished() => $_clearField(3);

  /// Apps and agents older than this must update before they carry on.
  @$pb.TagNumber(4)
  $core.String get minSupported => $_getSZ(3);
  @$pb.TagNumber(4)
  set minSupported($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMinSupported() => $_has(3);
  @$pb.TagNumber(4)
  void clearMinSupported() => $_clearField(4);

  /// By platform: android, windows (the app as a zip), agent-linux-amd64,
  /// agent-windows-amd64, hub-linux-amd64, tetherctl-linux-amd64,
  /// tetherctl-windows-amd64, herdr-linux-amd64, herdr-windows-amd64.
  @$pb.TagNumber(5)
  $pb.PbMap<$core.String, UpdateAsset> get platforms => $_getMap(4);

  /// "core" or "app". Empty on unified releases before the tracks split.
  @$pb.TagNumber(6)
  $core.String get track => $_getSZ(5);
  @$pb.TagNumber(6)
  set track($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTrack() => $_has(5);
  @$pb.TagNumber(6)
  void clearTrack() => $_clearField(6);

  /// A core feed's oldest compatible app version; empty on app feeds.
  @$pb.TagNumber(7)
  $core.String get minAppVersion => $_getSZ(6);
  @$pb.TagNumber(7)
  set minAppVersion($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasMinAppVersion() => $_has(6);
  @$pb.TagNumber(7)
  void clearMinAppVersion() => $_clearField(7);

  /// An app feed's required hub/core version; empty on core feeds.
  @$pb.TagNumber(8)
  $core.String get minCoreVersion => $_getSZ(7);
  @$pb.TagNumber(8)
  set minCoreVersion($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasMinCoreVersion() => $_has(7);
  @$pb.TagNumber(8)
  void clearMinCoreVersion() => $_clearField(8);
}

/// How far the hub has one transcript file. file is "" for the session's
/// own transcript, or "subagents/<name>.jsonl".
class HistoryPosition extends $pb.GeneratedMessage {
  factory HistoryPosition({
    $core.String? session,
    $core.String? file,
    $fixnum.Int64? offset,
    $core.String? head,
    $fixnum.Int64? headLen,
  }) {
    final result = HistoryPosition._();
    if (session != null) result.session = session;
    if (file != null) result.file = file;
    if (offset != null) result.offset = offset;
    if (head != null) result.head = head;
    if (headLen != null) result.headLen = headLen;
    return result;
  }

  HistoryPosition._();

  factory HistoryPosition.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HistoryPosition()..mergeFromBuffer(data, registry);
  factory HistoryPosition.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HistoryPosition()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HistoryPosition',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: HistoryPosition.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..aOS(2, _omitFieldNames ? '' : 'file')
    ..aInt64(3, _omitFieldNames ? '' : 'offset')
    ..aOS(4, _omitFieldNames ? '' : 'head')
    ..aInt64(5, _omitFieldNames ? '' : 'headLen')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HistoryPosition clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HistoryPosition copyWith(void Function(HistoryPosition) updates) =>
      super.copyWith((message) => updates(message as HistoryPosition))
          as HistoryPosition;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use HistoryPosition() / HistoryPosition.new instead')
  static HistoryPosition create() => HistoryPosition._();
  static $pb.GeneratedMessage $_createMessage() => HistoryPosition._();
  @$core.override
  HistoryPosition createEmptyInstance() => HistoryPosition._();
  @$core.pragma('dart2js:noInline')
  static HistoryPosition getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HistoryPosition>(
          HistoryPosition.$_createMessage);
  static HistoryPosition? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get file => $_getSZ(1);
  @$pb.TagNumber(2)
  set file($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFile() => $_has(1);
  @$pb.TagNumber(2)
  void clearFile() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get offset => $_getI64(2);
  @$pb.TagNumber(3)
  set offset($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOffset() => $_has(2);
  @$pb.TagNumber(3)
  void clearOffset() => $_clearField(3);

  /// sha256 (hex) of the file's first head_len bytes, as the hub got them:
  /// a file that no longer starts the same was rewritten and is sent again.
  @$pb.TagNumber(4)
  $core.String get head => $_getSZ(3);
  @$pb.TagNumber(4)
  set head($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasHead() => $_has(3);
  @$pb.TagNumber(4)
  void clearHead() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get headLen => $_getI64(4);
  @$pb.TagNumber(5)
  set headLen($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasHeadLen() => $_has(4);
  @$pb.TagNumber(5)
  void clearHeadLen() => $_clearField(5);
}

/// Whole lines of a transcript file from offset; reset starts the file over.
class HistoryChunk extends $pb.GeneratedMessage {
  factory HistoryChunk({
    $core.String? session,
    $core.String? file,
    $fixnum.Int64? offset,
    $core.List<$core.int>? data,
    $core.bool? reset,
    $fixnum.Int64? size,
    $fixnum.Int64? skip,
  }) {
    final result = HistoryChunk._();
    if (session != null) result.session = session;
    if (file != null) result.file = file;
    if (offset != null) result.offset = offset;
    if (data != null) result.data = data;
    if (reset != null) result.reset = reset;
    if (size != null) result.size = size;
    if (skip != null) result.skip = skip;
    return result;
  }

  HistoryChunk._();

  factory HistoryChunk.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HistoryChunk()..mergeFromBuffer(data, registry);
  factory HistoryChunk.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HistoryChunk()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HistoryChunk',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: HistoryChunk.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'session')
    ..aOS(2, _omitFieldNames ? '' : 'file')
    ..aInt64(3, _omitFieldNames ? '' : 'offset')
    ..a<$core.List<$core.int>>(
        4, _omitFieldNames ? '' : 'data', $pb.PbFieldType.OY)
    ..aOB(5, _omitFieldNames ? '' : 'reset')
    ..aInt64(6, _omitFieldNames ? '' : 'size')
    ..aInt64(7, _omitFieldNames ? '' : 'skip')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HistoryChunk clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HistoryChunk copyWith(void Function(HistoryChunk) updates) =>
      super.copyWith((message) => updates(message as HistoryChunk))
          as HistoryChunk;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use HistoryChunk() / HistoryChunk.new instead')
  static HistoryChunk create() => HistoryChunk._();
  static $pb.GeneratedMessage $_createMessage() => HistoryChunk._();
  @$core.override
  HistoryChunk createEmptyInstance() => HistoryChunk._();
  @$core.pragma('dart2js:noInline')
  static HistoryChunk getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HistoryChunk>(
          HistoryChunk.$_createMessage);
  static HistoryChunk? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get session => $_getSZ(0);
  @$pb.TagNumber(1)
  set session($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSession() => $_has(0);
  @$pb.TagNumber(1)
  void clearSession() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get file => $_getSZ(1);
  @$pb.TagNumber(2)
  set file($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFile() => $_has(1);
  @$pb.TagNumber(2)
  void clearFile() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get offset => $_getI64(2);
  @$pb.TagNumber(3)
  set offset($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOffset() => $_has(2);
  @$pb.TagNumber(3)
  void clearOffset() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.List<$core.int> get data => $_getN(3);
  @$pb.TagNumber(4)
  set data($core.List<$core.int> value) => $_setBytes(3, value);
  @$pb.TagNumber(4)
  $core.bool hasData() => $_has(3);
  @$pb.TagNumber(4)
  void clearData() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get reset => $_getBF(4);
  @$pb.TagNumber(5)
  set reset($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasReset() => $_has(4);
  @$pb.TagNumber(5)
  void clearReset() => $_clearField(5);

  /// The file's size when read.
  @$pb.TagNumber(6)
  $fixnum.Int64 get size => $_getI64(5);
  @$pb.TagNumber(6)
  set size($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasSize() => $_has(5);
  @$pb.TagNumber(6)
  void clearSize() => $_clearField(6);

  /// Bytes after data that the agent didn't send: a line too large for a
  /// message. The hub moves its position past them.
  @$pb.TagNumber(7)
  $fixnum.Int64 get skip => $_getI64(6);
  @$pb.TagNumber(7)
  set skip($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSkip() => $_has(6);
  @$pb.TagNumber(7)
  void clearSkip() => $_clearField(7);
}

class HistorySynced extends $pb.GeneratedMessage {
  factory HistorySynced({
    $fixnum.Int64? atMs,
  }) {
    final result = HistorySynced._();
    if (atMs != null) result.atMs = atMs;
    return result;
  }

  HistorySynced._();

  factory HistorySynced.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HistorySynced()..mergeFromBuffer(data, registry);
  factory HistorySynced.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HistorySynced()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HistorySynced',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: HistorySynced.$_createMessage)
    ..aInt64(1, _omitFieldNames ? '' : 'atMs')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HistorySynced clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HistorySynced copyWith(void Function(HistorySynced) updates) =>
      super.copyWith((message) => updates(message as HistorySynced))
          as HistorySynced;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use HistorySynced() / HistorySynced.new instead')
  static HistorySynced create() => HistorySynced._();
  static $pb.GeneratedMessage $_createMessage() => HistorySynced._();
  @$core.override
  HistorySynced createEmptyInstance() => HistorySynced._();
  @$core.pragma('dart2js:noInline')
  static HistorySynced getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HistorySynced>(
          HistorySynced.$_createMessage);
  static HistorySynced? _defaultInstance;

  @$pb.TagNumber(1)
  $fixnum.Int64 get atMs => $_getI64(0);
  @$pb.TagNumber(1)
  set atMs($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAtMs() => $_has(0);
  @$pb.TagNumber(1)
  void clearAtMs() => $_clearField(1);
}

/// One transcript line, as history: what was said or done, and where.
class HistoryEvent extends $pb.GeneratedMessage {
  factory HistoryEvent({
    $fixnum.Int64? seq,
    $core.String? session,
    $core.String? node,
    $core.String? file,
    $fixnum.Int64? offset,
    $core.String? eventId,
    $fixnum.Int64? tsMs,
    $core.String? kind,
    $core.String? text,
    $core.String? tool,
    $core.String? model,
    $core.String? cwd,
    $core.bool? redacted,
  }) {
    final result = HistoryEvent._();
    if (seq != null) result.seq = seq;
    if (session != null) result.session = session;
    if (node != null) result.node = node;
    if (file != null) result.file = file;
    if (offset != null) result.offset = offset;
    if (eventId != null) result.eventId = eventId;
    if (tsMs != null) result.tsMs = tsMs;
    if (kind != null) result.kind = kind;
    if (text != null) result.text = text;
    if (tool != null) result.tool = tool;
    if (model != null) result.model = model;
    if (cwd != null) result.cwd = cwd;
    if (redacted != null) result.redacted = redacted;
    return result;
  }

  HistoryEvent._();

  factory HistoryEvent.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HistoryEvent()..mergeFromBuffer(data, registry);
  factory HistoryEvent.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HistoryEvent()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HistoryEvent',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: HistoryEvent.$_createMessage)
    ..a<$fixnum.Int64>(1, _omitFieldNames ? '' : 'seq', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(2, _omitFieldNames ? '' : 'session')
    ..aOS(3, _omitFieldNames ? '' : 'node')
    ..aOS(4, _omitFieldNames ? '' : 'file')
    ..aInt64(5, _omitFieldNames ? '' : 'offset')
    ..aOS(6, _omitFieldNames ? '' : 'eventId')
    ..aInt64(7, _omitFieldNames ? '' : 'tsMs')
    ..aOS(8, _omitFieldNames ? '' : 'kind')
    ..aOS(9, _omitFieldNames ? '' : 'text')
    ..aOS(10, _omitFieldNames ? '' : 'tool')
    ..aOS(11, _omitFieldNames ? '' : 'model')
    ..aOS(12, _omitFieldNames ? '' : 'cwd')
    ..aOB(13, _omitFieldNames ? '' : 'redacted')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HistoryEvent clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HistoryEvent copyWith(void Function(HistoryEvent) updates) =>
      super.copyWith((message) => updates(message as HistoryEvent))
          as HistoryEvent;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use HistoryEvent() / HistoryEvent.new instead')
  static HistoryEvent create() => HistoryEvent._();
  static $pb.GeneratedMessage $_createMessage() => HistoryEvent._();
  @$core.override
  HistoryEvent createEmptyInstance() => HistoryEvent._();
  @$core.pragma('dart2js:noInline')
  static HistoryEvent getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HistoryEvent>(
          HistoryEvent.$_createMessage);
  static HistoryEvent? _defaultInstance;

  /// Grows with every event stored: the changes feed's cursor.
  @$pb.TagNumber(1)
  $fixnum.Int64 get seq => $_getI64(0);
  @$pb.TagNumber(1)
  set seq($fixnum.Int64 value) => $_setInt64(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSeq() => $_has(0);
  @$pb.TagNumber(1)
  void clearSeq() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get session => $_getSZ(1);
  @$pb.TagNumber(2)
  set session($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSession() => $_has(1);
  @$pb.TagNumber(2)
  void clearSession() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get node => $_getSZ(2);
  @$pb.TagNumber(3)
  set node($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasNode() => $_has(2);
  @$pb.TagNumber(3)
  void clearNode() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get file => $_getSZ(3);
  @$pb.TagNumber(4)
  set file($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasFile() => $_has(3);
  @$pb.TagNumber(4)
  void clearFile() => $_clearField(4);

  /// Byte offset of the line in its transcript file.
  @$pb.TagNumber(5)
  $fixnum.Int64 get offset => $_getI64(4);
  @$pb.TagNumber(5)
  set offset($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasOffset() => $_has(4);
  @$pb.TagNumber(5)
  void clearOffset() => $_clearField(5);

  /// The line's uuid, when it has one.
  @$pb.TagNumber(6)
  $core.String get eventId => $_getSZ(5);
  @$pb.TagNumber(6)
  set eventId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasEventId() => $_has(5);
  @$pb.TagNumber(6)
  void clearEventId() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get tsMs => $_getI64(6);
  @$pb.TagNumber(7)
  set tsMs($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasTsMs() => $_has(6);
  @$pb.TagNumber(7)
  void clearTsMs() => $_clearField(7);

  /// user, assistant, tool_use, tool_result, summary, system, state.
  @$pb.TagNumber(8)
  $core.String get kind => $_getSZ(7);
  @$pb.TagNumber(8)
  set kind($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasKind() => $_has(7);
  @$pb.TagNumber(8)
  void clearKind() => $_clearField(8);

  /// Plain text (secrets redacted when the hub is set to).
  @$pb.TagNumber(9)
  $core.String get text => $_getSZ(8);
  @$pb.TagNumber(9)
  set text($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasText() => $_has(8);
  @$pb.TagNumber(9)
  void clearText() => $_clearField(9);

  @$pb.TagNumber(10)
  $core.String get tool => $_getSZ(9);
  @$pb.TagNumber(10)
  set tool($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasTool() => $_has(9);
  @$pb.TagNumber(10)
  void clearTool() => $_clearField(10);

  @$pb.TagNumber(11)
  $core.String get model => $_getSZ(10);
  @$pb.TagNumber(11)
  set model($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasModel() => $_has(10);
  @$pb.TagNumber(11)
  void clearModel() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.String get cwd => $_getSZ(11);
  @$pb.TagNumber(12)
  set cwd($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasCwd() => $_has(11);
  @$pb.TagNumber(12)
  void clearCwd() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.bool get redacted => $_getBF(12);
  @$pb.TagNumber(13)
  set redacted($core.bool value) => $_setBool(12, value);
  @$pb.TagNumber(13)
  $core.bool hasRedacted() => $_has(12);
  @$pb.TagNumber(13)
  void clearRedacted() => $_clearField(13);
}

/// A page of history, oldest first. Pass before to get older events,
/// after to get newer ones.
class HistoryPage extends $pb.GeneratedMessage {
  factory HistoryPage({
    $core.Iterable<HistoryEvent>? events,
    $core.String? before,
    $core.String? after,
    $core.bool? moreBefore,
    $core.bool? moreAfter,
  }) {
    final result = HistoryPage._();
    if (events != null) result.events.addAll(events);
    if (before != null) result.before = before;
    if (after != null) result.after = after;
    if (moreBefore != null) result.moreBefore = moreBefore;
    if (moreAfter != null) result.moreAfter = moreAfter;
    return result;
  }

  HistoryPage._();

  factory HistoryPage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HistoryPage()..mergeFromBuffer(data, registry);
  factory HistoryPage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HistoryPage()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HistoryPage',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: HistoryPage.$_createMessage)
    ..pPM<HistoryEvent>(1, _omitFieldNames ? '' : 'events',
        subBuilder: HistoryEvent.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'before')
    ..aOS(3, _omitFieldNames ? '' : 'after')
    ..aOB(4, _omitFieldNames ? '' : 'moreBefore')
    ..aOB(5, _omitFieldNames ? '' : 'moreAfter')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HistoryPage clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HistoryPage copyWith(void Function(HistoryPage) updates) =>
      super.copyWith((message) => updates(message as HistoryPage))
          as HistoryPage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use HistoryPage() / HistoryPage.new instead')
  static HistoryPage create() => HistoryPage._();
  static $pb.GeneratedMessage $_createMessage() => HistoryPage._();
  @$core.override
  HistoryPage createEmptyInstance() => HistoryPage._();
  @$core.pragma('dart2js:noInline')
  static HistoryPage getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HistoryPage>(
          HistoryPage.$_createMessage);
  static HistoryPage? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<HistoryEvent> get events => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get before => $_getSZ(1);
  @$pb.TagNumber(2)
  set before($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBefore() => $_has(1);
  @$pb.TagNumber(2)
  void clearBefore() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get after => $_getSZ(2);
  @$pb.TagNumber(3)
  set after($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAfter() => $_has(2);
  @$pb.TagNumber(3)
  void clearAfter() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.bool get moreBefore => $_getBF(3);
  @$pb.TagNumber(4)
  set moreBefore($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMoreBefore() => $_has(3);
  @$pb.TagNumber(4)
  void clearMoreBefore() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get moreAfter => $_getBF(4);
  @$pb.TagNumber(5)
  set moreAfter($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMoreAfter() => $_has(4);
  @$pb.TagNumber(5)
  void clearMoreAfter() => $_clearField(5);
}

class HistoryHit extends $pb.GeneratedMessage {
  factory HistoryHit({
    HistoryEvent? event,
    $core.String? snippet,
    $core.String? chat,
  }) {
    final result = HistoryHit._();
    if (event != null) result.event = event;
    if (snippet != null) result.snippet = snippet;
    if (chat != null) result.chat = chat;
    return result;
  }

  HistoryHit._();

  factory HistoryHit.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HistoryHit()..mergeFromBuffer(data, registry);
  factory HistoryHit.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HistoryHit()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HistoryHit',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: HistoryHit.$_createMessage)
    ..aOM<HistoryEvent>(1, _omitFieldNames ? '' : 'event',
        subBuilder: HistoryEvent.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'snippet')
    ..aOS(3, _omitFieldNames ? '' : 'chat')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HistoryHit clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HistoryHit copyWith(void Function(HistoryHit) updates) =>
      super.copyWith((message) => updates(message as HistoryHit)) as HistoryHit;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use HistoryHit() / HistoryHit.new instead')
  static HistoryHit create() => HistoryHit._();
  static $pb.GeneratedMessage $_createMessage() => HistoryHit._();
  @$core.override
  HistoryHit createEmptyInstance() => HistoryHit._();
  @$core.pragma('dart2js:noInline')
  static HistoryHit getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<HistoryHit>(HistoryHit.$_createMessage);
  static HistoryHit? _defaultInstance;

  @$pb.TagNumber(1)
  HistoryEvent get event => $_getN(0);
  @$pb.TagNumber(1)
  set event(HistoryEvent value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasEvent() => $_has(0);
  @$pb.TagNumber(1)
  void clearEvent() => $_clearField(1);
  @$pb.TagNumber(1)
  HistoryEvent ensureEvent() => $_ensure(0);

  /// The matching words in [brackets].
  @$pb.TagNumber(2)
  $core.String get snippet => $_getSZ(1);
  @$pb.TagNumber(2)
  set snippet($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSnippet() => $_has(1);
  @$pb.TagNumber(2)
  void clearSnippet() => $_clearField(2);

  /// The chat the session is in, if any.
  @$pb.TagNumber(3)
  $core.String get chat => $_getSZ(2);
  @$pb.TagNumber(3)
  set chat($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasChat() => $_has(2);
  @$pb.TagNumber(3)
  void clearChat() => $_clearField(3);
}

class HistorySearch extends $pb.GeneratedMessage {
  factory HistorySearch({
    $core.Iterable<HistoryHit>? hits,
  }) {
    final result = HistorySearch._();
    if (hits != null) result.hits.addAll(hits);
    return result;
  }

  HistorySearch._();

  factory HistorySearch.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HistorySearch()..mergeFromBuffer(data, registry);
  factory HistorySearch.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HistorySearch()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HistorySearch',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: HistorySearch.$_createMessage)
    ..pPM<HistoryHit>(1, _omitFieldNames ? '' : 'hits',
        subBuilder: HistoryHit.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HistorySearch clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HistorySearch copyWith(void Function(HistorySearch) updates) =>
      super.copyWith((message) => updates(message as HistorySearch))
          as HistorySearch;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use HistorySearch() / HistorySearch.new instead')
  static HistorySearch create() => HistorySearch._();
  static $pb.GeneratedMessage $_createMessage() => HistorySearch._();
  @$core.override
  HistorySearch createEmptyInstance() => HistorySearch._();
  @$core.pragma('dart2js:noInline')
  static HistorySearch getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HistorySearch>(
          HistorySearch.$_createMessage);
  static HistorySearch? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<HistoryHit> get hits => $_getList(0);
}

/// GET /api/v1/history/changes?since=: events stored after the cursor.
class HistoryChanges extends $pb.GeneratedMessage {
  factory HistoryChanges({
    $core.Iterable<HistoryEvent>? events,
    $fixnum.Int64? cursor,
    $core.bool? more,
    $core.Iterable<HistoryPosition>? resets,
  }) {
    final result = HistoryChanges._();
    if (events != null) result.events.addAll(events);
    if (cursor != null) result.cursor = cursor;
    if (more != null) result.more = more;
    if (resets != null) result.resets.addAll(resets);
    return result;
  }

  HistoryChanges._();

  factory HistoryChanges.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HistoryChanges()..mergeFromBuffer(data, registry);
  factory HistoryChanges.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HistoryChanges()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HistoryChanges',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: HistoryChanges.$_createMessage)
    ..pPM<HistoryEvent>(1, _omitFieldNames ? '' : 'events',
        subBuilder: HistoryEvent.$_createMessage)
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'cursor', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOB(3, _omitFieldNames ? '' : 'more')
    ..pPM<HistoryPosition>(4, _omitFieldNames ? '' : 'resets',
        subBuilder: HistoryPosition.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HistoryChanges clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HistoryChanges copyWith(void Function(HistoryChanges) updates) =>
      super.copyWith((message) => updates(message as HistoryChanges))
          as HistoryChanges;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use HistoryChanges() / HistoryChanges.new instead')
  static HistoryChanges create() => HistoryChanges._();
  static $pb.GeneratedMessage $_createMessage() => HistoryChanges._();
  @$core.override
  HistoryChanges createEmptyInstance() => HistoryChanges._();
  @$core.pragma('dart2js:noInline')
  static HistoryChanges getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HistoryChanges>(
          HistoryChanges.$_createMessage);
  static HistoryChanges? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<HistoryEvent> get events => $_getList(0);

  @$pb.TagNumber(2)
  $fixnum.Int64 get cursor => $_getI64(1);
  @$pb.TagNumber(2)
  set cursor($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCursor() => $_has(1);
  @$pb.TagNumber(2)
  void clearCursor() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.bool get more => $_getBF(2);
  @$pb.TagNumber(3)
  set more($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMore() => $_has(2);
  @$pb.TagNumber(3)
  void clearMore() => $_clearField(3);

  /// Files started over since the cursor: drop what you have of them.
  @$pb.TagNumber(4)
  $pb.PbList<HistoryPosition> get resets => $_getList(3);
}

class HistoryNodeStatus extends $pb.GeneratedMessage {
  factory HistoryNodeStatus({
    $core.String? node,
    $fixnum.Int64? syncedMs,
    $fixnum.Int64? files,
    $fixnum.Int64? bytes,
    $fixnum.Int64? events,
  }) {
    final result = HistoryNodeStatus._();
    if (node != null) result.node = node;
    if (syncedMs != null) result.syncedMs = syncedMs;
    if (files != null) result.files = files;
    if (bytes != null) result.bytes = bytes;
    if (events != null) result.events = events;
    return result;
  }

  HistoryNodeStatus._();

  factory HistoryNodeStatus.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HistoryNodeStatus()..mergeFromBuffer(data, registry);
  factory HistoryNodeStatus.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HistoryNodeStatus()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HistoryNodeStatus',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: HistoryNodeStatus.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'node')
    ..aInt64(2, _omitFieldNames ? '' : 'syncedMs')
    ..aInt64(3, _omitFieldNames ? '' : 'files')
    ..aInt64(4, _omitFieldNames ? '' : 'bytes')
    ..aInt64(5, _omitFieldNames ? '' : 'events')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HistoryNodeStatus clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HistoryNodeStatus copyWith(void Function(HistoryNodeStatus) updates) =>
      super.copyWith((message) => updates(message as HistoryNodeStatus))
          as HistoryNodeStatus;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use HistoryNodeStatus() / HistoryNodeStatus.new instead')
  static HistoryNodeStatus create() => HistoryNodeStatus._();
  static $pb.GeneratedMessage $_createMessage() => HistoryNodeStatus._();
  @$core.override
  HistoryNodeStatus createEmptyInstance() => HistoryNodeStatus._();
  @$core.pragma('dart2js:noInline')
  static HistoryNodeStatus getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HistoryNodeStatus>(
          HistoryNodeStatus.$_createMessage);
  static HistoryNodeStatus? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get node => $_getSZ(0);
  @$pb.TagNumber(1)
  set node($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasNode() => $_has(0);
  @$pb.TagNumber(1)
  void clearNode() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get syncedMs => $_getI64(1);
  @$pb.TagNumber(2)
  set syncedMs($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSyncedMs() => $_has(1);
  @$pb.TagNumber(2)
  void clearSyncedMs() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get files => $_getI64(2);
  @$pb.TagNumber(3)
  set files($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFiles() => $_has(2);
  @$pb.TagNumber(3)
  void clearFiles() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get bytes => $_getI64(3);
  @$pb.TagNumber(4)
  set bytes($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasBytes() => $_has(3);
  @$pb.TagNumber(4)
  void clearBytes() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get events => $_getI64(4);
  @$pb.TagNumber(5)
  set events($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEvents() => $_has(4);
  @$pb.TagNumber(5)
  void clearEvents() => $_clearField(5);
}

class HistoryStatus extends $pb.GeneratedMessage {
  factory HistoryStatus({
    $core.Iterable<HistoryNodeStatus>? nodes,
    $fixnum.Int64? events,
    $fixnum.Int64? bytes,
  }) {
    final result = HistoryStatus._();
    if (nodes != null) result.nodes.addAll(nodes);
    if (events != null) result.events = events;
    if (bytes != null) result.bytes = bytes;
    return result;
  }

  HistoryStatus._();

  factory HistoryStatus.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HistoryStatus()..mergeFromBuffer(data, registry);
  factory HistoryStatus.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      HistoryStatus()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HistoryStatus',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: HistoryStatus.$_createMessage)
    ..pPM<HistoryNodeStatus>(1, _omitFieldNames ? '' : 'nodes',
        subBuilder: HistoryNodeStatus.$_createMessage)
    ..aInt64(2, _omitFieldNames ? '' : 'events')
    ..aInt64(3, _omitFieldNames ? '' : 'bytes')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HistoryStatus clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HistoryStatus copyWith(void Function(HistoryStatus) updates) =>
      super.copyWith((message) => updates(message as HistoryStatus))
          as HistoryStatus;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use HistoryStatus() / HistoryStatus.new instead')
  static HistoryStatus create() => HistoryStatus._();
  static $pb.GeneratedMessage $_createMessage() => HistoryStatus._();
  @$core.override
  HistoryStatus createEmptyInstance() => HistoryStatus._();
  @$core.pragma('dart2js:noInline')
  static HistoryStatus getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HistoryStatus>(
          HistoryStatus.$_createMessage);
  static HistoryStatus? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<HistoryNodeStatus> get nodes => $_getList(0);

  @$pb.TagNumber(2)
  $fixnum.Int64 get events => $_getI64(1);
  @$pb.TagNumber(2)
  set events($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasEvents() => $_has(1);
  @$pb.TagNumber(2)
  void clearEvents() => $_clearField(2);

  @$pb.TagNumber(3)
  $fixnum.Int64 get bytes => $_getI64(2);
  @$pb.TagNumber(3)
  set bytes($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasBytes() => $_has(2);
  @$pb.TagNumber(3)
  void clearBytes() => $_clearField(3);
}

class Heartbeat extends $pb.GeneratedMessage {
  factory Heartbeat() => Heartbeat._();

  Heartbeat._();

  factory Heartbeat.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Heartbeat()..mergeFromBuffer(data, registry);
  factory Heartbeat.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Heartbeat()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Heartbeat',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: Heartbeat.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Heartbeat clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Heartbeat copyWith(void Function(Heartbeat) updates) =>
      super.copyWith((message) => updates(message as Heartbeat)) as Heartbeat;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Heartbeat() / Heartbeat.new instead')
  static Heartbeat create() => Heartbeat._();
  static $pb.GeneratedMessage $_createMessage() => Heartbeat._();
  @$core.override
  Heartbeat createEmptyInstance() => Heartbeat._();
  @$core.pragma('dart2js:noInline')
  static Heartbeat getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Heartbeat>(Heartbeat.$_createMessage);
  static Heartbeat? _defaultInstance;
}

/// A key from a project's sealed setup file (PUT /api/v1/projects/{repo}/files),
/// put into a job's environment when it starts.
class EnvRef extends $pb.GeneratedMessage {
  factory EnvRef({
    $core.String? repo,
    $core.String? file,
    $core.Iterable<$core.String>? keys,
  }) {
    final result = EnvRef._();
    if (repo != null) result.repo = repo;
    if (file != null) result.file = file;
    if (keys != null) result.keys.addAll(keys);
    return result;
  }

  EnvRef._();

  factory EnvRef.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EnvRef()..mergeFromBuffer(data, registry);
  factory EnvRef.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      EnvRef()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EnvRef',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: EnvRef.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'repo')
    ..aOS(2, _omitFieldNames ? '' : 'file')
    ..pPS(3, _omitFieldNames ? '' : 'keys')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EnvRef clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EnvRef copyWith(void Function(EnvRef) updates) =>
      super.copyWith((message) => updates(message as EnvRef)) as EnvRef;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use EnvRef() / EnvRef.new instead')
  static EnvRef create() => EnvRef._();
  static $pb.GeneratedMessage $_createMessage() => EnvRef._();
  @$core.override
  EnvRef createEmptyInstance() => EnvRef._();
  @$core.pragma('dart2js:noInline')
  static EnvRef getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EnvRef>(EnvRef.$_createMessage);
  static EnvRef? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get repo => $_getSZ(0);
  @$pb.TagNumber(1)
  set repo($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRepo() => $_has(0);
  @$pb.TagNumber(1)
  void clearRepo() => $_clearField(1);

  /// The file's path in the project, e.g. ".env".
  @$pb.TagNumber(2)
  $core.String get file => $_getSZ(1);
  @$pb.TagNumber(2)
  set file($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFile() => $_has(1);
  @$pb.TagNumber(2)
  void clearFile() => $_clearField(2);

  /// The keys to take; empty takes every key in the file.
  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get keys => $_getList(2);
}

class JobSpec extends $pb.GeneratedMessage {
  factory JobSpec({
    $core.String? name,
    $core.String? node,
    $core.String? cwd,
    $core.String? command,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? env,
    $core.Iterable<EnvRef>? envFrom,
    $core.int? port,
    $core.String? restart,
    $core.int? restartLimit,
    $core.String? checkpoint,
    $core.bool? needsGpu,
    $core.bool? queueWhenBusy,
    $core.String? schedule,
  }) {
    final result = JobSpec._();
    if (name != null) result.name = name;
    if (node != null) result.node = node;
    if (cwd != null) result.cwd = cwd;
    if (command != null) result.command = command;
    if (env != null) result.env.addEntries(env);
    if (envFrom != null) result.envFrom.addAll(envFrom);
    if (port != null) result.port = port;
    if (restart != null) result.restart = restart;
    if (restartLimit != null) result.restartLimit = restartLimit;
    if (checkpoint != null) result.checkpoint = checkpoint;
    if (needsGpu != null) result.needsGpu = needsGpu;
    if (queueWhenBusy != null) result.queueWhenBusy = queueWhenBusy;
    if (schedule != null) result.schedule = schedule;
    return result;
  }

  JobSpec._();

  factory JobSpec.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      JobSpec()..mergeFromBuffer(data, registry);
  factory JobSpec.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      JobSpec()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'JobSpec',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: JobSpec.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'node')
    ..aOS(3, _omitFieldNames ? '' : 'cwd')
    ..aOS(4, _omitFieldNames ? '' : 'command')
    ..m<$core.String, $core.String>(5, _omitFieldNames ? '' : 'env',
        entryClassName: 'JobSpec.EnvEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('tether.v1'))
    ..pPM<EnvRef>(6, _omitFieldNames ? '' : 'envFrom',
        subBuilder: EnvRef.$_createMessage)
    ..aI(7, _omitFieldNames ? '' : 'port')
    ..aOS(8, _omitFieldNames ? '' : 'restart')
    ..aI(9, _omitFieldNames ? '' : 'restartLimit')
    ..aOS(10, _omitFieldNames ? '' : 'checkpoint')
    ..aOB(11, _omitFieldNames ? '' : 'needsGpu')
    ..aOB(12, _omitFieldNames ? '' : 'queueWhenBusy')
    ..aOS(13, _omitFieldNames ? '' : 'schedule')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JobSpec clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JobSpec copyWith(void Function(JobSpec) updates) =>
      super.copyWith((message) => updates(message as JobSpec)) as JobSpec;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use JobSpec() / JobSpec.new instead')
  static JobSpec create() => JobSpec._();
  static $pb.GeneratedMessage $_createMessage() => JobSpec._();
  @$core.override
  JobSpec createEmptyInstance() => JobSpec._();
  @$core.pragma('dart2js:noInline')
  static JobSpec getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<JobSpec>(JobSpec.$_createMessage);
  static JobSpec? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get node => $_getSZ(1);
  @$pb.TagNumber(2)
  set node($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNode() => $_has(1);
  @$pb.TagNumber(2)
  void clearNode() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get cwd => $_getSZ(2);
  @$pb.TagNumber(3)
  set cwd($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCwd() => $_has(2);
  @$pb.TagNumber(3)
  void clearCwd() => $_clearField(3);

  /// Run by the platform's shell (sh -c, cmd /c).
  @$pb.TagNumber(4)
  $core.String get command => $_getSZ(3);
  @$pb.TagNumber(4)
  set command($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCommand() => $_has(3);
  @$pb.TagNumber(4)
  void clearCommand() => $_clearField(4);

  /// Plain values, kept with the job; secrets go in env_from.
  @$pb.TagNumber(5)
  $pb.PbMap<$core.String, $core.String> get env => $_getMap(4);

  @$pb.TagNumber(6)
  $pb.PbList<EnvRef> get envFrom => $_getList(5);

  /// A server's port: the app links to it over the tailnet.
  @$pb.TagNumber(7)
  $core.int get port => $_getIZ(6);
  @$pb.TagNumber(7)
  set port($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasPort() => $_has(6);
  @$pb.TagNumber(7)
  void clearPort() => $_clearField(7);

  /// never (default), on-failure or always.
  @$pb.TagNumber(8)
  $core.String get restart => $_getSZ(7);
  @$pb.TagNumber(8)
  set restart($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasRestart() => $_has(7);
  @$pb.TagNumber(8)
  void clearRestart() => $_clearField(8);

  /// Restarts at most this many times; 0 means 5.
  @$pb.TagNumber(9)
  $core.int get restartLimit => $_getIZ(8);
  @$pb.TagNumber(9)
  set restartLimit($core.int value) => $_setSignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasRestartLimit() => $_has(8);
  @$pb.TagNumber(9)
  void clearRestartLimit() => $_clearField(9);

  /// Run in cwd before a stop, to let the job save its state.
  @$pb.TagNumber(10)
  $core.String get checkpoint => $_getSZ(9);
  @$pb.TagNumber(10)
  set checkpoint($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasCheckpoint() => $_has(9);
  @$pb.TagNumber(10)
  void clearCheckpoint() => $_clearField(10);

  /// Needs a machine with a GPU.
  @$pb.TagNumber(11)
  $core.bool get needsGpu => $_getBF(10);
  @$pb.TagNumber(11)
  set needsGpu($core.bool value) => $_setBool(10, value);
  @$pb.TagNumber(11)
  $core.bool hasNeedsGpu() => $_has(10);
  @$pb.TagNumber(11)
  void clearNeedsGpu() => $_clearField(11);

  /// Queue if the device is currently occupied or outside the free-time window.
  @$pb.TagNumber(12)
  $core.bool get queueWhenBusy => $_getBF(11);
  @$pb.TagNumber(12)
  set queueWhenBusy($core.bool value) => $_setBool(11, value);
  @$pb.TagNumber(12)
  $core.bool hasQueueWhenBusy() => $_has(11);
  @$pb.TagNumber(12)
  void clearQueueWhenBusy() => $_clearField(12);

  /// Schedule policy: "now", "next_free", or specific slot id.
  @$pb.TagNumber(13)
  $core.String get schedule => $_getSZ(12);
  @$pb.TagNumber(13)
  set schedule($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasSchedule() => $_has(12);
  @$pb.TagNumber(13)
  void clearSchedule() => $_clearField(13);
}

class Job extends $pb.GeneratedMessage {
  factory Job({
    $core.String? id,
    JobSpec? spec,
    JobState? state,
    $fixnum.Int64? createdMs,
    $fixnum.Int64? startedMs,
    $fixnum.Int64? endedMs,
    $core.int? exitCode,
    $core.int? pid,
    $core.int? restarts,
    $core.String? error,
    $fixnum.Int64? updatedMs,
    $core.String? address,
    $core.String? by,
    $core.String? owner,
  }) {
    final result = Job._();
    if (id != null) result.id = id;
    if (spec != null) result.spec = spec;
    if (state != null) result.state = state;
    if (createdMs != null) result.createdMs = createdMs;
    if (startedMs != null) result.startedMs = startedMs;
    if (endedMs != null) result.endedMs = endedMs;
    if (exitCode != null) result.exitCode = exitCode;
    if (pid != null) result.pid = pid;
    if (restarts != null) result.restarts = restarts;
    if (error != null) result.error = error;
    if (updatedMs != null) result.updatedMs = updatedMs;
    if (address != null) result.address = address;
    if (by != null) result.by = by;
    if (owner != null) result.owner = owner;
    return result;
  }

  Job._();

  factory Job.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Job()..mergeFromBuffer(data, registry);
  factory Job.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Job()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Job',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: Job.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOM<JobSpec>(2, _omitFieldNames ? '' : 'spec',
        subBuilder: JobSpec.$_createMessage)
    ..aE<JobState>(3, _omitFieldNames ? '' : 'state',
        enumValues: JobState.values)
    ..aInt64(4, _omitFieldNames ? '' : 'createdMs')
    ..aInt64(5, _omitFieldNames ? '' : 'startedMs')
    ..aInt64(6, _omitFieldNames ? '' : 'endedMs')
    ..aI(7, _omitFieldNames ? '' : 'exitCode')
    ..aI(8, _omitFieldNames ? '' : 'pid')
    ..aI(9, _omitFieldNames ? '' : 'restarts')
    ..aOS(10, _omitFieldNames ? '' : 'error')
    ..aInt64(11, _omitFieldNames ? '' : 'updatedMs')
    ..aOS(12, _omitFieldNames ? '' : 'address')
    ..aOS(13, _omitFieldNames ? '' : 'by')
    ..aOS(14, _omitFieldNames ? '' : 'owner')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Job clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Job copyWith(void Function(Job) updates) =>
      super.copyWith((message) => updates(message as Job)) as Job;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Job() / Job.new instead')
  static Job create() => Job._();
  static $pb.GeneratedMessage $_createMessage() => Job._();
  @$core.override
  Job createEmptyInstance() => Job._();
  @$core.pragma('dart2js:noInline')
  static Job getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Job>(Job.$_createMessage);
  static Job? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  JobSpec get spec => $_getN(1);
  @$pb.TagNumber(2)
  set spec(JobSpec value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSpec() => $_has(1);
  @$pb.TagNumber(2)
  void clearSpec() => $_clearField(2);
  @$pb.TagNumber(2)
  JobSpec ensureSpec() => $_ensure(1);

  @$pb.TagNumber(3)
  JobState get state => $_getN(2);
  @$pb.TagNumber(3)
  set state(JobState value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasState() => $_has(2);
  @$pb.TagNumber(3)
  void clearState() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get createdMs => $_getI64(3);
  @$pb.TagNumber(4)
  set createdMs($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCreatedMs() => $_has(3);
  @$pb.TagNumber(4)
  void clearCreatedMs() => $_clearField(4);

  @$pb.TagNumber(5)
  $fixnum.Int64 get startedMs => $_getI64(4);
  @$pb.TagNumber(5)
  set startedMs($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasStartedMs() => $_has(4);
  @$pb.TagNumber(5)
  void clearStartedMs() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get endedMs => $_getI64(5);
  @$pb.TagNumber(6)
  set endedMs($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasEndedMs() => $_has(5);
  @$pb.TagNumber(6)
  void clearEndedMs() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get exitCode => $_getIZ(6);
  @$pb.TagNumber(7)
  set exitCode($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasExitCode() => $_has(6);
  @$pb.TagNumber(7)
  void clearExitCode() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get pid => $_getIZ(7);
  @$pb.TagNumber(8)
  set pid($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasPid() => $_has(7);
  @$pb.TagNumber(8)
  void clearPid() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.int get restarts => $_getIZ(8);
  @$pb.TagNumber(9)
  set restarts($core.int value) => $_setSignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasRestarts() => $_has(8);
  @$pb.TagNumber(9)
  void clearRestarts() => $_clearField(9);

  /// Why it failed or was lost.
  @$pb.TagNumber(10)
  $core.String get error => $_getSZ(9);
  @$pb.TagNumber(10)
  set error($core.String value) => $_setString(9, value);
  @$pb.TagNumber(10)
  $core.bool hasError() => $_has(9);
  @$pb.TagNumber(10)
  void clearError() => $_clearField(10);

  @$pb.TagNumber(11)
  $fixnum.Int64 get updatedMs => $_getI64(10);
  @$pb.TagNumber(11)
  set updatedMs($fixnum.Int64 value) => $_setInt64(10, value);
  @$pb.TagNumber(11)
  $core.bool hasUpdatedMs() => $_has(10);
  @$pb.TagNumber(11)
  void clearUpdatedMs() => $_clearField(11);

  /// http://<machine>:<port> on the tailnet, set by the hub for a job with a port.
  @$pb.TagNumber(12)
  $core.String get address => $_getSZ(11);
  @$pb.TagNumber(12)
  set address($core.String value) => $_setString(11, value);
  @$pb.TagNumber(12)
  $core.bool hasAddress() => $_has(11);
  @$pb.TagNumber(12)
  void clearAddress() => $_clearField(12);

  /// Who started it: an app's name, or the MCP.
  @$pb.TagNumber(13)
  $core.String get by => $_getSZ(12);
  @$pb.TagNumber(13)
  set by($core.String value) => $_setString(12, value);
  @$pb.TagNumber(13)
  $core.bool hasBy() => $_has(12);
  @$pb.TagNumber(13)
  void clearBy() => $_clearField(13);

  /// The user who started it; set by the hub.
  @$pb.TagNumber(14)
  $core.String get owner => $_getSZ(13);
  @$pb.TagNumber(14)
  set owner($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasOwner() => $_has(13);
  @$pb.TagNumber(14)
  void clearOwner() => $_clearField(14);
}

class JobList extends $pb.GeneratedMessage {
  factory JobList({
    $core.Iterable<Job>? jobs,
  }) {
    final result = JobList._();
    if (jobs != null) result.jobs.addAll(jobs);
    return result;
  }

  JobList._();

  factory JobList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      JobList()..mergeFromBuffer(data, registry);
  factory JobList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      JobList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'JobList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: JobList.$_createMessage)
    ..pPM<Job>(1, _omitFieldNames ? '' : 'jobs',
        subBuilder: Job.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JobList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JobList copyWith(void Function(JobList) updates) =>
      super.copyWith((message) => updates(message as JobList)) as JobList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use JobList() / JobList.new instead')
  static JobList create() => JobList._();
  static $pb.GeneratedMessage $_createMessage() => JobList._();
  @$core.override
  JobList createEmptyInstance() => JobList._();
  @$core.pragma('dart2js:noInline')
  static JobList getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<JobList>(JobList.$_createMessage);
  static JobList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Job> get jobs => $_getList(0);
}

class JobReport extends $pb.GeneratedMessage {
  factory JobReport({
    $core.Iterable<Job>? jobs,
    $core.bool? full,
  }) {
    final result = JobReport._();
    if (jobs != null) result.jobs.addAll(jobs);
    if (full != null) result.full = full;
    return result;
  }

  JobReport._();

  factory JobReport.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      JobReport()..mergeFromBuffer(data, registry);
  factory JobReport.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      JobReport()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'JobReport',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: JobReport.$_createMessage)
    ..pPM<Job>(1, _omitFieldNames ? '' : 'jobs',
        subBuilder: Job.$_createMessage)
    ..aOB(2, _omitFieldNames ? '' : 'full')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JobReport clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JobReport copyWith(void Function(JobReport) updates) =>
      super.copyWith((message) => updates(message as JobReport)) as JobReport;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use JobReport() / JobReport.new instead')
  static JobReport create() => JobReport._();
  static $pb.GeneratedMessage $_createMessage() => JobReport._();
  @$core.override
  JobReport createEmptyInstance() => JobReport._();
  @$core.pragma('dart2js:noInline')
  static JobReport getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<JobReport>(JobReport.$_createMessage);
  static JobReport? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Job> get jobs => $_getList(0);

  /// Every job the agent has; the hub marks the node's others lost.
  @$pb.TagNumber(2)
  $core.bool get full => $_getBF(1);
  @$pb.TagNumber(2)
  set full($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFull() => $_has(1);
  @$pb.TagNumber(2)
  void clearFull() => $_clearField(2);
}

class JobLog extends $pb.GeneratedMessage {
  factory JobLog({
    $core.String? job,
    $core.Iterable<$core.String>? lines,
    $core.bool? replace,
  }) {
    final result = JobLog._();
    if (job != null) result.job = job;
    if (lines != null) result.lines.addAll(lines);
    if (replace != null) result.replace = replace;
    return result;
  }

  JobLog._();

  factory JobLog.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      JobLog()..mergeFromBuffer(data, registry);
  factory JobLog.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      JobLog()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'JobLog',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: JobLog.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'job')
    ..pPS(2, _omitFieldNames ? '' : 'lines')
    ..aOB(3, _omitFieldNames ? '' : 'replace')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JobLog clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JobLog copyWith(void Function(JobLog) updates) =>
      super.copyWith((message) => updates(message as JobLog)) as JobLog;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use JobLog() / JobLog.new instead')
  static JobLog create() => JobLog._();
  static $pb.GeneratedMessage $_createMessage() => JobLog._();
  @$core.override
  JobLog createEmptyInstance() => JobLog._();
  @$core.pragma('dart2js:noInline')
  static JobLog getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<JobLog>(JobLog.$_createMessage);
  static JobLog? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get job => $_getSZ(0);
  @$pb.TagNumber(1)
  set job($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasJob() => $_has(0);
  @$pb.TagNumber(1)
  void clearJob() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get lines => $_getList(1);

  /// The lines are the log's tail so far, not new ones: they replace what the hub has.
  @$pb.TagNumber(3)
  $core.bool get replace => $_getBF(2);
  @$pb.TagNumber(3)
  set replace($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasReplace() => $_has(2);
  @$pb.TagNumber(3)
  void clearReplace() => $_clearField(3);
}

/// GET /api/v1/jobs/{id}/logs?tail=N
class JobLogTail extends $pb.GeneratedMessage {
  factory JobLogTail({
    $core.String? job,
    $core.Iterable<$core.String>? lines,
  }) {
    final result = JobLogTail._();
    if (job != null) result.job = job;
    if (lines != null) result.lines.addAll(lines);
    return result;
  }

  JobLogTail._();

  factory JobLogTail.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      JobLogTail()..mergeFromBuffer(data, registry);
  factory JobLogTail.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      JobLogTail()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'JobLogTail',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'tether.v1'),
      createEmptyInstance: JobLogTail.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'job')
    ..pPS(2, _omitFieldNames ? '' : 'lines')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JobLogTail clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JobLogTail copyWith(void Function(JobLogTail) updates) =>
      super.copyWith((message) => updates(message as JobLogTail)) as JobLogTail;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use JobLogTail() / JobLogTail.new instead')
  static JobLogTail create() => JobLogTail._();
  static $pb.GeneratedMessage $_createMessage() => JobLogTail._();
  @$core.override
  JobLogTail createEmptyInstance() => JobLogTail._();
  @$core.pragma('dart2js:noInline')
  static JobLogTail getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<JobLogTail>(JobLogTail.$_createMessage);
  static JobLogTail? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get job => $_getSZ(0);
  @$pb.TagNumber(1)
  set job($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasJob() => $_has(0);
  @$pb.TagNumber(1)
  void clearJob() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$core.String> get lines => $_getList(1);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
