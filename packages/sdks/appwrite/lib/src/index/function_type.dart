import 'package:pulumi/pulumi.dart' as pulumi;

import 'function_args.dart';
import 'function_state.dart';

class FunctionType extends pulumi.CustomResource {
  /// Machine specification for deployment builds.
  late final pulumi.Output<String> buildSpecification;

  /// The build command used to build the deployment.
  late final pulumi.Output<String?> commands;

  /// The function creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The active deployment ID.
  late final pulumi.Output<String> deploymentId;

  /// How many days to keep non-active deployments before automatic deletion.
  late final pulumi.Output<int?> deploymentRetention;

  /// Whether the function is enabled. Defaults to true.
  late final pulumi.Output<bool> enabled;

  /// The entrypoint file used to execute the deployment.
  late final pulumi.Output<String?> entrypoint;

  /// Events that trigger the function.
  late final pulumi.Output<List<String>?> events;

  /// Execution permissions (e.g. users, teams, roles).
  late final pulumi.Output<List<String>?> executes;

  /// The function ID. Changing this forces a new resource to be created.
  late final pulumi.Output<String> functionId;

  /// VCS (Version Control System) installation ID.
  late final pulumi.Output<String?> installationId;

  /// Minutes between scheduled executions. Appwrite picks a fixed offset for each function, so runs are spread out rather than all starting on the hour. Free and Education plans on Appwrite Cloud require at least 60. Conflicts with `schedule`.
  late final pulumi.Output<int?> interval;

  /// Whether execution logs are enabled. When disabled, executions will be slightly faster. Defaults to true.
  late final pulumi.Output<bool> logging;

  /// The function name.
  late final pulumi.Output<String> name;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// VCS (Version Control System) branch name.
  late final pulumi.Output<String?> providerBranch;

  /// VCS (Version Control System) repository ID.
  late final pulumi.Output<String?> providerRepositoryId;

  /// Path to function in VCS repository.
  late final pulumi.Output<String?> providerRootDirectory;

  /// Whether VCS silent mode is enabled (no comments on pull requests).
  late final pulumi.Output<bool?> providerSilentMode;

  /// The function execution runtime (e.g. node-22, python-3.11, dart-3.5).
  late final pulumi.Output<String> runtime;

  /// Machine specification for executions.
  late final pulumi.Output<String> runtimeSpecification;

  /// Function execution schedule in CRON format. Conflicts with `interval`.
  late final pulumi.Output<String?> schedule;

  /// Allowed permission scopes.
  late final pulumi.Output<List<String>?> scopes;

  /// Function execution timeout in seconds. Defaults to 15.
  late final pulumi.Output<int> timeout;

  /// The function last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [FunctionType].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [FunctionType]. {@macro pulumi_index_function_function_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  FunctionType(
    String name, {
    FunctionArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/function:Function',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.1',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    buildSpecification = registerOutput<String>('buildSpecification');
    commands = registerOutput<String?>('commands');
    createdAt = registerOutput<String>('createdAt');
    deploymentId = registerOutput<String>('deploymentId');
    deploymentRetention = registerOutput<int?>('deploymentRetention');
    enabled = registerOutput<bool>('enabled');
    entrypoint = registerOutput<String?>('entrypoint');
    events = registerOutput<List<String>?>(
      'events',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    executes = registerOutput<List<String>?>(
      'executes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    functionId = registerOutput<String>('functionId');
    installationId = registerOutput<String?>('installationId');
    interval = registerOutput<int?>('interval');
    logging = registerOutput<bool>('logging');
    this.name = registerOutput<String>('name');
    projectId = registerOutput<String>('projectId');
    providerBranch = registerOutput<String?>('providerBranch');
    providerRepositoryId = registerOutput<String?>('providerRepositoryId');
    providerRootDirectory = registerOutput<String?>('providerRootDirectory');
    providerSilentMode = registerOutput<bool?>('providerSilentMode');
    runtime = registerOutput<String>('runtime');
    runtimeSpecification = registerOutput<String>('runtimeSpecification');
    schedule = registerOutput<String?>('schedule');
    scopes = registerOutput<List<String>?>(
      'scopes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    timeout = registerOutput<int>('timeout');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [FunctionType] resource's state with the given [name] and [id].
  static FunctionType get(
    String name,
    pulumi.Input<String> id, {
    FunctionState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return FunctionType._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  FunctionType._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/function:Function',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    buildSpecification = registerOutput<String>('buildSpecification');
    commands = registerOutput<String?>('commands');
    createdAt = registerOutput<String>('createdAt');
    deploymentId = registerOutput<String>('deploymentId');
    deploymentRetention = registerOutput<int?>('deploymentRetention');
    enabled = registerOutput<bool>('enabled');
    entrypoint = registerOutput<String?>('entrypoint');
    events = registerOutput<List<String>?>(
      'events',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    executes = registerOutput<List<String>?>(
      'executes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    functionId = registerOutput<String>('functionId');
    installationId = registerOutput<String?>('installationId');
    interval = registerOutput<int?>('interval');
    logging = registerOutput<bool>('logging');
    this.name = registerOutput<String>('name');
    projectId = registerOutput<String>('projectId');
    providerBranch = registerOutput<String?>('providerBranch');
    providerRepositoryId = registerOutput<String?>('providerRepositoryId');
    providerRootDirectory = registerOutput<String?>('providerRootDirectory');
    providerSilentMode = registerOutput<bool?>('providerSilentMode');
    runtime = registerOutput<String>('runtime');
    runtimeSpecification = registerOutput<String>('runtimeSpecification');
    schedule = registerOutput<String?>('schedule');
    scopes = registerOutput<List<String>?>(
      'scopes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    timeout = registerOutput<int>('timeout');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [FunctionType] resource.
  FunctionType.reference(String urn)
    : super(
        'appwrite:index/function:Function',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    buildSpecification = registerOutput<String>('buildSpecification');
    commands = registerOutput<String?>('commands');
    createdAt = registerOutput<String>('createdAt');
    deploymentId = registerOutput<String>('deploymentId');
    deploymentRetention = registerOutput<int?>('deploymentRetention');
    enabled = registerOutput<bool>('enabled');
    entrypoint = registerOutput<String?>('entrypoint');
    events = registerOutput<List<String>?>(
      'events',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    executes = registerOutput<List<String>?>(
      'executes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    functionId = registerOutput<String>('functionId');
    installationId = registerOutput<String?>('installationId');
    interval = registerOutput<int?>('interval');
    logging = registerOutput<bool>('logging');
    name = registerOutput<String>('name');
    projectId = registerOutput<String>('projectId');
    providerBranch = registerOutput<String?>('providerBranch');
    providerRepositoryId = registerOutput<String?>('providerRepositoryId');
    providerRootDirectory = registerOutput<String?>('providerRootDirectory');
    providerSilentMode = registerOutput<bool?>('providerSilentMode');
    runtime = registerOutput<String>('runtime');
    runtimeSpecification = registerOutput<String>('runtimeSpecification');
    schedule = registerOutput<String?>('schedule');
    scopes = registerOutput<List<String>?>(
      'scopes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    timeout = registerOutput<int>('timeout');
    updatedAt = registerOutput<String>('updatedAt');
  }
}
