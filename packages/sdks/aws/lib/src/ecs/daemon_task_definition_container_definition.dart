// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'daemon_task_definition_container_definition_depends_on.dart';
import 'daemon_task_definition_container_definition_environment.dart';
import 'daemon_task_definition_container_definition_environment_file.dart';
import 'daemon_task_definition_container_definition_firelens_configuration.dart';
import 'daemon_task_definition_container_definition_health_check.dart';
import 'daemon_task_definition_container_definition_linux_parameters.dart';
import 'daemon_task_definition_container_definition_log_configuration.dart';
import 'daemon_task_definition_container_definition_mount_point.dart';
import 'daemon_task_definition_container_definition_repository_credentials.dart';
import 'daemon_task_definition_container_definition_restart_policy.dart';
import 'daemon_task_definition_container_definition_secret.dart';
import 'daemon_task_definition_container_definition_system_control.dart';
import 'daemon_task_definition_container_definition_ulimit.dart';

class const DaemonTaskDefinitionContainerDefinition({
  /// Command that is passed to the container.
  final pulumi.Input<List<String>?>? commands,

  /// Number of CPU units reserved for the container.
  final pulumi.Input<int?>? cpu,

  /// Dependencies defined for container startup and shutdown. Detailed below.
  final pulumi.Input<List<DaemonTaskDefinitionContainerDefinitionDependsOn>?>?
  dependsOns,

  /// Entry point that is passed to the container.
  final pulumi.Input<List<String>?>? entryPoints,

  /// List of files containing the environment variables to pass to a container. Detailed below.
  final pulumi.Input<
    List<DaemonTaskDefinitionContainerDefinitionEnvironmentFile>?
  >?
  environmentFiles,

  /// Environment variables to pass to a container. Detailed below.
  final pulumi.Input<List<DaemonTaskDefinitionContainerDefinitionEnvironment>?>?
  environments,

  /// If the essential parameter of a container is marked as true, and that container fails or stops for any reason, all other containers that are part of the task are stopped.
  final pulumi.Input<bool?>? essential,

  /// FireLens configuration for the container. Detailed below.
  final pulumi.Input<
    DaemonTaskDefinitionContainerDefinitionFirelensConfiguration?
  >?
  firelensConfiguration,

  /// Container health check command and associated configuration parameters for the container. Detailed below.
  final pulumi.Input<DaemonTaskDefinitionContainerDefinitionHealthCheck?>?
  healthCheck,

  /// Image used to start a container.
  required final pulumi.Input<String> image,

  /// When this parameter is true, you can deploy containerized applications that require stdin or a tty to be allocated.
  final pulumi.Input<bool?>? interactive,

  /// Linux-specific modifications that are applied to the container. Detailed below.
  final pulumi.Input<DaemonTaskDefinitionContainerDefinitionLinuxParameters?>?
  linuxParameters,

  /// Log configuration specification for the container. Detailed below.
  final pulumi.Input<DaemonTaskDefinitionContainerDefinitionLogConfiguration?>?
  logConfiguration,

  /// Amount (in MiB) of memory to present to the container.
  final pulumi.Input<int?>? memory,

  /// Soft limit (in MiB) of memory to reserve for the container.
  final pulumi.Input<int?>? memoryReservation,

  /// Mount points for data volumes in your container. Detailed below.
  final pulumi.Input<List<DaemonTaskDefinitionContainerDefinitionMountPoint>?>?
  mountPoints,

  /// Name of a container.
  final pulumi.Input<String?>? name,

  /// When this parameter is true, the container is given elevated privileges on the host container instance.
  final pulumi.Input<bool?>? privileged,

  /// When this parameter is true, a TTY is allocated.
  final pulumi.Input<bool?>? pseudoTerminal,

  /// When this parameter is true, the container is given read-only access to its root file system.
  final pulumi.Input<bool?>? readonlyRootFilesystem,

  /// Private repository authentication credentials to use. Detailed below.
  final pulumi.Input<
    DaemonTaskDefinitionContainerDefinitionRepositoryCredentials?
  >?
  repositoryCredentials,

  /// Restart policy for a container. Detailed below.
  final pulumi.Input<DaemonTaskDefinitionContainerDefinitionRestartPolicy?>?
  restartPolicy,

  /// Secrets to pass to the container. Detailed below.
  final pulumi.Input<List<DaemonTaskDefinitionContainerDefinitionSecret>?>?
  secrets,

  /// Time duration (in seconds) to wait before giving up on resolving dependencies for a container.
  final pulumi.Input<int?>? startTimeout,

  /// Time duration (in seconds) to wait before the container is forcefully killed if it doesn't exit normally on its own.
  final pulumi.Input<int?>? stopTimeout,

  /// List of namespaced kernel parameters to set in the container. Detailed below.
  final pulumi.Input<
    List<DaemonTaskDefinitionContainerDefinitionSystemControl>?
  >?
  systemControls,

  /// List of ulimits to set in the container. Detailed below.
  final pulumi.Input<List<DaemonTaskDefinitionContainerDefinitionUlimit>?>?
  ulimits,

  /// User to use inside the container.
  final pulumi.Input<String?>? user,

  /// Working directory to run commands inside the container.
  final pulumi.Input<String?>? workingDirectory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commands': ?commands,
      'cpu': ?cpu,
      'dependsOns':
          ?pulumi.Input.mapOptionalInputValue<
            List<DaemonTaskDefinitionContainerDefinitionDependsOn>,
            List<Map<String, dynamic>>
          >(
            dependsOns,
            (value) =>
                pulumi.Input.encodeList<
                  DaemonTaskDefinitionContainerDefinitionDependsOn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'entryPoints': ?entryPoints,
      'environmentFiles':
          ?pulumi.Input.mapOptionalInputValue<
            List<DaemonTaskDefinitionContainerDefinitionEnvironmentFile>,
            List<Map<String, dynamic>>
          >(
            environmentFiles,
            (value) =>
                pulumi.Input.encodeList<
                  DaemonTaskDefinitionContainerDefinitionEnvironmentFile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'environments':
          ?pulumi.Input.mapOptionalInputValue<
            List<DaemonTaskDefinitionContainerDefinitionEnvironment>,
            List<Map<String, dynamic>>
          >(
            environments,
            (value) =>
                pulumi.Input.encodeList<
                  DaemonTaskDefinitionContainerDefinitionEnvironment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'essential': ?essential,
      'firelensConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DaemonTaskDefinitionContainerDefinitionFirelensConfiguration,
            Map<String, dynamic>
          >(firelensConfiguration, (value) => value.toMap()),
      'healthCheck':
          ?pulumi.Input.mapOptionalInputValue<
            DaemonTaskDefinitionContainerDefinitionHealthCheck,
            Map<String, dynamic>
          >(healthCheck, (value) => value.toMap()),
      'image': image,
      'interactive': ?interactive,
      'linuxParameters':
          ?pulumi.Input.mapOptionalInputValue<
            DaemonTaskDefinitionContainerDefinitionLinuxParameters,
            Map<String, dynamic>
          >(linuxParameters, (value) => value.toMap()),
      'logConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DaemonTaskDefinitionContainerDefinitionLogConfiguration,
            Map<String, dynamic>
          >(logConfiguration, (value) => value.toMap()),
      'memory': ?memory,
      'memoryReservation': ?memoryReservation,
      'mountPoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<DaemonTaskDefinitionContainerDefinitionMountPoint>,
            List<Map<String, dynamic>>
          >(
            mountPoints,
            (value) =>
                pulumi.Input.encodeList<
                  DaemonTaskDefinitionContainerDefinitionMountPoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'privileged': ?privileged,
      'pseudoTerminal': ?pseudoTerminal,
      'readonlyRootFilesystem': ?readonlyRootFilesystem,
      'repositoryCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            DaemonTaskDefinitionContainerDefinitionRepositoryCredentials,
            Map<String, dynamic>
          >(repositoryCredentials, (value) => value.toMap()),
      'restartPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            DaemonTaskDefinitionContainerDefinitionRestartPolicy,
            Map<String, dynamic>
          >(restartPolicy, (value) => value.toMap()),
      'secrets':
          ?pulumi.Input.mapOptionalInputValue<
            List<DaemonTaskDefinitionContainerDefinitionSecret>,
            List<Map<String, dynamic>>
          >(
            secrets,
            (value) =>
                pulumi.Input.encodeList<
                  DaemonTaskDefinitionContainerDefinitionSecret,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'startTimeout': ?startTimeout,
      'stopTimeout': ?stopTimeout,
      'systemControls':
          ?pulumi.Input.mapOptionalInputValue<
            List<DaemonTaskDefinitionContainerDefinitionSystemControl>,
            List<Map<String, dynamic>>
          >(
            systemControls,
            (value) =>
                pulumi.Input.encodeList<
                  DaemonTaskDefinitionContainerDefinitionSystemControl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ulimits':
          ?pulumi.Input.mapOptionalInputValue<
            List<DaemonTaskDefinitionContainerDefinitionUlimit>,
            List<Map<String, dynamic>>
          >(
            ulimits,
            (value) =>
                pulumi.Input.encodeList<
                  DaemonTaskDefinitionContainerDefinitionUlimit,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'user': ?user,
      'workingDirectory': ?workingDirectory,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commands: pulumi.decodeOptionalInput(
        map['commands'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cpu: pulumi.decodeOptionalInput(map['cpu'], pulumi.decodeInt),
      dependsOns: pulumi.decodeOptionalInput(
        map['dependsOns'],
        (value) => pulumi.decodeObjectList(
          value,
          DaemonTaskDefinitionContainerDefinitionDependsOn.fromMap,
        ),
      ),
      entryPoints: pulumi.decodeOptionalInput(
        map['entryPoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      environmentFiles: pulumi.decodeOptionalInput(
        map['environmentFiles'],
        (value) => pulumi.decodeObjectList(
          value,
          DaemonTaskDefinitionContainerDefinitionEnvironmentFile.fromMap,
        ),
      ),
      environments: pulumi.decodeOptionalInput(
        map['environments'],
        (value) => pulumi.decodeObjectList(
          value,
          DaemonTaskDefinitionContainerDefinitionEnvironment.fromMap,
        ),
      ),
      essential: pulumi.decodeOptionalInput(
        map['essential'],
        pulumi.decodeBool,
      ),
      firelensConfiguration: pulumi.decodeOptionalObjectInput(
        map['firelensConfiguration'],
        DaemonTaskDefinitionContainerDefinitionFirelensConfiguration.fromMap,
      ),
      healthCheck: pulumi.decodeOptionalObjectInput(
        map['healthCheck'],
        DaemonTaskDefinitionContainerDefinitionHealthCheck.fromMap,
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      interactive: pulumi.decodeOptionalInput(
        map['interactive'],
        pulumi.decodeBool,
      ),
      linuxParameters: pulumi.decodeOptionalObjectInput(
        map['linuxParameters'],
        DaemonTaskDefinitionContainerDefinitionLinuxParameters.fromMap,
      ),
      logConfiguration: pulumi.decodeOptionalObjectInput(
        map['logConfiguration'],
        DaemonTaskDefinitionContainerDefinitionLogConfiguration.fromMap,
      ),
      memory: pulumi.decodeOptionalInput(map['memory'], pulumi.decodeInt),
      memoryReservation: pulumi.decodeOptionalInput(
        map['memoryReservation'],
        pulumi.decodeInt,
      ),
      mountPoints: pulumi.decodeOptionalInput(
        map['mountPoints'],
        (value) => pulumi.decodeObjectList(
          value,
          DaemonTaskDefinitionContainerDefinitionMountPoint.fromMap,
        ),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privileged: pulumi.decodeOptionalInput(
        map['privileged'],
        pulumi.decodeBool,
      ),
      pseudoTerminal: pulumi.decodeOptionalInput(
        map['pseudoTerminal'],
        pulumi.decodeBool,
      ),
      readonlyRootFilesystem: pulumi.decodeOptionalInput(
        map['readonlyRootFilesystem'],
        pulumi.decodeBool,
      ),
      repositoryCredentials: pulumi.decodeOptionalObjectInput(
        map['repositoryCredentials'],
        DaemonTaskDefinitionContainerDefinitionRepositoryCredentials.fromMap,
      ),
      restartPolicy: pulumi.decodeOptionalObjectInput(
        map['restartPolicy'],
        DaemonTaskDefinitionContainerDefinitionRestartPolicy.fromMap,
      ),
      secrets: pulumi.decodeOptionalInput(
        map['secrets'],
        (value) => pulumi.decodeObjectList(
          value,
          DaemonTaskDefinitionContainerDefinitionSecret.fromMap,
        ),
      ),
      startTimeout: pulumi.decodeOptionalInput(
        map['startTimeout'],
        pulumi.decodeInt,
      ),
      stopTimeout: pulumi.decodeOptionalInput(
        map['stopTimeout'],
        pulumi.decodeInt,
      ),
      systemControls: pulumi.decodeOptionalInput(
        map['systemControls'],
        (value) => pulumi.decodeObjectList(
          value,
          DaemonTaskDefinitionContainerDefinitionSystemControl.fromMap,
        ),
      ),
      ulimits: pulumi.decodeOptionalInput(
        map['ulimits'],
        (value) => pulumi.decodeObjectList(
          value,
          DaemonTaskDefinitionContainerDefinitionUlimit.fromMap,
        ),
      ),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
      workingDirectory: pulumi.decodeOptionalInput(
        map['workingDirectory'],
        pulumi.decodeString,
      ),
    );
  }
}
