import 'package:pulumi/pulumi.dart' as pulumi;

import 'task_args.dart';

/// Creates a new agent task for the specified organization. The request must include a prompt (the user event message) that initiates the task. The message is a user message, so its discriminator field must be set to "type": "user_message". Set the 'permissionMode' field in the request body to restrict the agent to read-only operations. Returns the created task details including task ID, name, status, and timestamp.
class Task extends pulumi.CustomResource {
  /// The Custom Agent definition this task was run as, if any. Null for tasks run by a user directly rather than as a saved agent.
  late final pulumi.Output<String?> agentDefinitionId;

  /// Approval mode for this task. Valid values: 'manual', 'auto', 'balanced'.
  late final pulumi.Output<String> approvalMode;

  /// When the task was archived. Null while the task remains active.
  late final pulumi.Output<String?> archivedAt;

  /// The async trigger source for this task. Null for sync tasks.
  late final pulumi.Output<String?> asyncTriggerType;

  /// Percentage of the context window (1-100) at which the agent triggers conversation compaction. Populated alongside contextWindowTokens when token usage data is available; omitted otherwise.
  late final pulumi.Output<int?> contextCompactionThresholdPercent;

  /// Total input tokens consumed across all model invocations for this task. Approximate context window usage.
  late final pulumi.Output<int?> contextUsedTokens;

  /// Maximum context window size in tokens for the primary model used by this task.
  late final pulumi.Output<int?> contextWindowTokens;

  /// When the task was created, in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// Information about the user who created this task.
  late final pulumi.Output<dynamic> createdBy;

  /// Pulumi entities (stacks, projects, etc.) that provide context for the agent.
  late final pulumi.Output<List<dynamic>> entities;

  /// Whether the task accepts user interaction. Read-only tasks do not accept follow-up input.
  late final pulumi.Output<String?> interactionMode;

  /// Whether this task is shared with other org members.
  late final pulumi.Output<bool> isShared;

  /// When the task runtime last reported a heartbeat. Null if the runtime has never checked in.
  late final pulumi.Output<String?> lastHeartbeat;

  /// The model the task's main loop last ran on, as its provider reported it. Null until the task has used a model.
  late final pulumi.Output<String?> model;

  /// The model provider the task's turns run on, pinned at its first turn: 'pulumi' for Pulumi's built-in models, or the name of one of the organization's model providers. Null until the first turn.
  late final pulumi.Output<String?> modelProvider;

  /// Display name for the task, typically auto-generated from the initial user message.
  late final pulumi.Output<String> name;

  /// The number of pending inputs waiting behind this task. Present for tasks that can receive asynchronous inputs.
  late final pulumi.Output<int?> pendingInputCount;

  /// The permission scope for the task.
  late final pulumi.Output<String?> permissionMode;

  /// Whether the task is in plan mode. Set based on the first user message.
  late final pulumi.Output<bool> planMode;

  /// The id of the RBAC role this task assumes. Null when the task runs with the creating user's own permissions (no assumed role).
  late final pulumi.Output<String?> role;

  /// The display name of the RBAC role this task assumes. Null when the task has no assumed role or the role no longer exists.
  late final pulumi.Output<String?> roleName;

  /// The current runtime phase for this task. Null until the runtime checks in.
  late final pulumi.Output<String?> runtimePhase;

  /// When the task was first shared. Null if never shared.
  late final pulumi.Output<String?> sharedAt;

  /// The origin that triggered this task. Valid values: 'console', 'cli', 'slack', 'schedule', 'api', 'github', 'code-review'.
  late final pulumi.Output<String?> source;

  /// The automation that spawned this task, if the task was created by an automation run.
  late final pulumi.Output<String?> sourceAutomationID;

  /// Current execution status of the task.
  late final pulumi.Output<String> status;

  /// Whether the task was started synchronously by a user or asynchronously by background automation.
  late final pulumi.Output<String> taskType;

  /// Total Neo tokens consumed across all model invocations for this task. Neo tokens are the priced unit used for billing — distinct from the raw model input tokens surfaced in contextUsedTokens / contextWindowTokens.
  late final pulumi.Output<int> tokensUsed;

  /// Where tools are executed for this task. Valid values: 'cloud', 'cli'.
  late final pulumi.Output<String?> toolExecutionMode;

  /// The version control system this task operates against. Set for tasks that target a specific VCS platform (e.g. code reviews). Null for tasks with no VCS context.
  late final pulumi.Output<String?> vcsProvider;

  /// Creates a new [Task].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [Task]. {@macro pulumi_api_agents_task_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  Task(String name, {TaskArgs? args, pulumi.CustomResourceOptions? options})
    : super(
        'pulumiservice:api/agents:Task',
        name,
        pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
        options ?? pulumi.CustomResourceOptions(),
      ) {
    agentDefinitionId = registerOutput<String?>('agentDefinitionId');
    approvalMode = registerOutput<String>('approvalMode');
    archivedAt = registerOutput<String?>('archivedAt');
    asyncTriggerType = registerOutput<String?>('asyncTriggerType');
    contextCompactionThresholdPercent = registerOutput<int?>(
      'contextCompactionThresholdPercent',
    );
    contextUsedTokens = registerOutput<int?>('contextUsedTokens');
    contextWindowTokens = registerOutput<int?>('contextWindowTokens');
    createdAt = registerOutput<String>('createdAt');
    createdBy = registerOutput<dynamic>('createdBy');
    entities = registerOutput<List<dynamic>>(
      'entities',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
    interactionMode = registerOutput<String?>('interactionMode');
    isShared = registerOutput<bool>('isShared');
    lastHeartbeat = registerOutput<String?>('lastHeartbeat');
    model = registerOutput<String?>('model');
    modelProvider = registerOutput<String?>('modelProvider');
    this.name = registerOutput<String>('name');
    pendingInputCount = registerOutput<int?>('pendingInputCount');
    permissionMode = registerOutput<String?>('permissionMode');
    planMode = registerOutput<bool>('planMode');
    role = registerOutput<String?>('role');
    roleName = registerOutput<String?>('roleName');
    runtimePhase = registerOutput<String?>('runtimePhase');
    sharedAt = registerOutput<String?>('sharedAt');
    source = registerOutput<String?>('source');
    sourceAutomationID = registerOutput<String?>('sourceAutomationID');
    status = registerOutput<String>('status');
    taskType = registerOutput<String>('taskType');
    tokensUsed = registerOutput<int>('tokensUsed');
    toolExecutionMode = registerOutput<String?>('toolExecutionMode');
    vcsProvider = registerOutput<String?>('vcsProvider');
  }

  /// Creates a typed reference to an existing [Task] resource.
  Task.reference(String urn)
    : super(
        'pulumiservice:api/agents:Task',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    agentDefinitionId = registerOutput<String?>('agentDefinitionId');
    approvalMode = registerOutput<String>('approvalMode');
    archivedAt = registerOutput<String?>('archivedAt');
    asyncTriggerType = registerOutput<String?>('asyncTriggerType');
    contextCompactionThresholdPercent = registerOutput<int?>(
      'contextCompactionThresholdPercent',
    );
    contextUsedTokens = registerOutput<int?>('contextUsedTokens');
    contextWindowTokens = registerOutput<int?>('contextWindowTokens');
    createdAt = registerOutput<String>('createdAt');
    createdBy = registerOutput<dynamic>('createdBy');
    entities = registerOutput<List<dynamic>>(
      'entities',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, (value) => value),
      ),
    );
    interactionMode = registerOutput<String?>('interactionMode');
    isShared = registerOutput<bool>('isShared');
    lastHeartbeat = registerOutput<String?>('lastHeartbeat');
    model = registerOutput<String?>('model');
    modelProvider = registerOutput<String?>('modelProvider');
    name = registerOutput<String>('name');
    pendingInputCount = registerOutput<int?>('pendingInputCount');
    permissionMode = registerOutput<String?>('permissionMode');
    planMode = registerOutput<bool>('planMode');
    role = registerOutput<String?>('role');
    roleName = registerOutput<String?>('roleName');
    runtimePhase = registerOutput<String?>('runtimePhase');
    sharedAt = registerOutput<String?>('sharedAt');
    source = registerOutput<String?>('source');
    sourceAutomationID = registerOutput<String?>('sourceAutomationID');
    status = registerOutput<String>('status');
    taskType = registerOutput<String>('taskType');
    tokensUsed = registerOutput<int>('tokensUsed');
    toolExecutionMode = registerOutput<String?>('toolExecutionMode');
    vcsProvider = registerOutput<String?>('vcsProvider');
  }
}
