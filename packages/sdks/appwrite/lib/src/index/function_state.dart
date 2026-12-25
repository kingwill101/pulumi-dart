import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Function resources.
class const FunctionState({
  /// Machine specification for deployment builds.
  final pulumi.Input<String?>? buildSpecification,

  /// The build command used to build the deployment.
  final pulumi.Input<String?>? commands,

  /// The function creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The active deployment ID.
  final pulumi.Input<String?>? deploymentId,

  /// How many days to keep non-active deployments before automatic deletion.
  final pulumi.Input<int?>? deploymentRetention,

  /// Whether the function is enabled. Defaults to true.
  final pulumi.Input<bool?>? enabled,

  /// The entrypoint file used to execute the deployment.
  final pulumi.Input<String?>? entrypoint,

  /// Events that trigger the function.
  final pulumi.Input<List<String>?>? events,

  /// Execution permissions (e.g. users, teams, roles).
  final pulumi.Input<List<String>?>? executes,

  /// The function ID. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? functionId,

  /// VCS (Version Control System) installation ID.
  final pulumi.Input<String?>? installationId,

  /// Minutes between scheduled executions. Appwrite picks a fixed offset for each function, so runs are spread out rather than all starting on the hour. Free and Education plans on Appwrite Cloud require at least 60. Conflicts with `schedule`.
  final pulumi.Input<int?>? interval,

  /// Whether execution logs are enabled. When disabled, executions will be slightly faster. Defaults to true.
  final pulumi.Input<bool?>? logging,

  /// The function name.
  final pulumi.Input<String?>? name,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// VCS (Version Control System) branch name.
  final pulumi.Input<String?>? providerBranch,

  /// VCS (Version Control System) repository ID.
  final pulumi.Input<String?>? providerRepositoryId,

  /// Path to function in VCS repository.
  final pulumi.Input<String?>? providerRootDirectory,

  /// Whether VCS silent mode is enabled (no comments on pull requests).
  final pulumi.Input<bool?>? providerSilentMode,

  /// The function execution runtime (e.g. node-22, python-3.11, dart-3.5).
  final pulumi.Input<String?>? runtime,

  /// Machine specification for executions.
  final pulumi.Input<String?>? runtimeSpecification,

  /// Function execution schedule in CRON format. Conflicts with `interval`.
  final pulumi.Input<String?>? schedule,

  /// Allowed permission scopes.
  final pulumi.Input<List<String>?>? scopes,

  /// Function execution timeout in seconds. Defaults to 15.
  final pulumi.Input<int?>? timeout,

  /// The function last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buildSpecification': ?buildSpecification,
      'commands': ?commands,
      'createdAt': ?createdAt,
      'deploymentId': ?deploymentId,
      'deploymentRetention': ?deploymentRetention,
      'enabled': ?enabled,
      'entrypoint': ?entrypoint,
      'events': ?events,
      'executes': ?executes,
      'functionId': ?functionId,
      'installationId': ?installationId,
      'interval': ?interval,
      'logging': ?logging,
      'name': ?name,
      'projectId': ?projectId,
      'providerBranch': ?providerBranch,
      'providerRepositoryId': ?providerRepositoryId,
      'providerRootDirectory': ?providerRootDirectory,
      'providerSilentMode': ?providerSilentMode,
      'runtime': ?runtime,
      'runtimeSpecification': ?runtimeSpecification,
      'schedule': ?schedule,
      'scopes': ?scopes,
      'timeout': ?timeout,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buildSpecification: pulumi.decodeOptionalInput(
        map['buildSpecification'],
        pulumi.decodeString,
      ),
      commands: pulumi.decodeOptionalInput(
        map['commands'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      deploymentId: pulumi.decodeOptionalInput(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      deploymentRetention: pulumi.decodeOptionalInput(
        map['deploymentRetention'],
        pulumi.decodeInt,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      entrypoint: pulumi.decodeOptionalInput(
        map['entrypoint'],
        pulumi.decodeString,
      ),
      events: pulumi.decodeOptionalInput(
        map['events'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      executes: pulumi.decodeOptionalInput(
        map['executes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      functionId: pulumi.decodeOptionalInput(
        map['functionId'],
        pulumi.decodeString,
      ),
      installationId: pulumi.decodeOptionalInput(
        map['installationId'],
        pulumi.decodeString,
      ),
      interval: pulumi.decodeOptionalInput(map['interval'], pulumi.decodeInt),
      logging: pulumi.decodeOptionalInput(map['logging'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      providerBranch: pulumi.decodeOptionalInput(
        map['providerBranch'],
        pulumi.decodeString,
      ),
      providerRepositoryId: pulumi.decodeOptionalInput(
        map['providerRepositoryId'],
        pulumi.decodeString,
      ),
      providerRootDirectory: pulumi.decodeOptionalInput(
        map['providerRootDirectory'],
        pulumi.decodeString,
      ),
      providerSilentMode: pulumi.decodeOptionalInput(
        map['providerSilentMode'],
        pulumi.decodeBool,
      ),
      runtime: pulumi.decodeOptionalInput(map['runtime'], pulumi.decodeString),
      runtimeSpecification: pulumi.decodeOptionalInput(
        map['runtimeSpecification'],
        pulumi.decodeString,
      ),
      schedule: pulumi.decodeOptionalInput(
        map['schedule'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeInt),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
