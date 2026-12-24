// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'awsvpc_port_mapping.dart';
import 'container_dependency.dart';
import 'container_health_check.dart';
import 'container_logging.dart';
import 'environment_file.dart';
import 'environment_variable.dart';
import 'fargate_credential_spec.dart';
import 'linux_parameters.dart';
import 'system_control.dart';
import 'ulimit.dart';
import 'volume_from.dart';

class const ContainerDefinition({
  /// The command passed to the container.
  ///
  /// Default - The command configured in the container image.
  final pulumi.Input<List<String>?>? command,

  /// CPU units reserved for this container. Within a task CPU limit, these control relative shares
  /// under contention.
  ///
  /// Default - No minimum CPU reservation.
  final pulumi.Input<double?>? cpuUnits,

  /// Domainless Active Directory authentication using an S3 credential specification. This component
  /// currently supports this integration only for Fargate-only tasks.
  ///
  /// Default - No Active Directory authentication.
  final pulumi.Input<FargateCredentialSpec?>? credentialSpec,

  /// Startup ordering dependencies on other containers. ECS reverses them during shutdown.
  ///
  /// Default - No dependencies.
  final pulumi.Input<List<ContainerDependency>?>? dependsOn,

  /// Labels to add to the container.
  ///
  /// Default - No labels.
  final pulumi.Input<Map<String, String>?>? dockerLabels,

  /// The entry point passed to the container.
  ///
  /// Default - The entry point configured in the container image.
  ///
  /// For more information, see [Dockerfile
  /// ENTRYPOINT](https://docs.docker.com/reference/dockerfile/#entrypoint).
  final pulumi.Input<List<String>?>? entryPoint,

  /// Environment variables keyed by name, including ordinary values, Pulumi secret-marked values,
  /// and references to existing SSM parameters or Secrets Manager secrets.
  ///
  /// Default - No environment variables.
  final pulumi.Input<Map<String, EnvironmentVariable>?>? environment,

  /// Environment files passed to the container.
  final pulumi.Input<List<EnvironmentFile>?>? environmentFiles,

  /// Whether the container is essential to the task.
  ///
  /// If an essential container stops, ECS stops all other containers in the task. Each task must
  /// have at least one essential container.
  ///
  /// Default - `true`.
  final pulumi.Input<bool?>? essential,

  /// Positive whole number of physical GPUs reserved for this container. Does not work with Fargate
  /// capability
  ///
  /// Default - No GPUs.
  final pulumi.Input<double?>? gpuCount,

  /// The health check command and settings for the container.
  ///
  /// Use a health check when the container can remain running while the application is unhealthy,
  /// such as an unresponsive server or a worker that has stopped processing jobs. A health check is
  /// not required merely to validate startup configuration if the application exits when that
  /// validation fails.
  ///
  /// ECS services can replace tasks with unhealthy essential containers. A health check does not
  /// provide automatic replacement for standalone tasks.
  ///
  /// ECS only monitors health checks specified in the task definition. It does not monitor a health
  /// check configured only in the container image.
  ///
  /// Default - No ECS container health check.
  ///
  /// For more information, see [Determine Amazon ECS task health using container health
  /// checks](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/healthcheck.html).
  final pulumi.Input<ContainerHealthCheck?>? healthCheck,

  /// The image used to start the container.
  required final pulumi.Input<String> image,

  /// Whether to keep standard input open for the container when no client is attached.
  ///
  /// Default - `false`.
  final pulumi.Input<bool?>? interactive,

  /// Linux capability and init-process settings. Fargate permits adding only SYS_PTRACE.
  final pulumi.Input<LinuxParameters?>? linuxParameters,

  /// Log collection. AWSX grants the execution role access to the configured log group.
  ///
  /// Default - CloudWatch logging with a shared log group created by this component.
  final pulumi.Input<ContainerLogging?>? logging,

  /// Hard memory limit in MiB. ECS stops the container if it exceeds this limit. Must exceed
  /// memoryReservationMiB when both are set.
  ///
  /// Default - No container-level hard memory limit. A task memory limit or container reservation is
  /// required.
  final pulumi.Input<double?>? memoryMiB,

  /// Soft memory reservation in MiB. The container can grow beyond this reservation when memory is
  /// available, up to its hard limit or the task's shared memory limit.
  ///
  /// Default - No soft memory reservation.
  final pulumi.Input<double?>? memoryReservationMiB,

  /// Ports exposed on the task's network interface.
  final pulumi.Input<List<AwsvpcPortMapping>?>? portMappings,

  /// Run with elevated host privileges. Not supported by Fargate.
  ///
  /// Default - false.
  final pulumi.Input<bool?>? privileged,

  /// Whether to allocate a TTY for the container.
  ///
  /// Default - `false`.
  final pulumi.Input<bool?>? pseudoTerminal,

  /// Whether the container has read-only access to its root file system.
  ///
  /// Default - `false`.
  final pulumi.Input<bool?>? readonlyRootFilesystem,

  /// Time in seconds to wait for this container's startup dependencies to become ready.
  ///
  /// Fargate accepts 2 through 120 seconds. Managed Instances allows up to 600 seconds. EC2 allows
  /// up to 120 seconds. Every selected compatibility's limit applies.
  ///
  /// Default - No container-specific startup timeout.
  final pulumi.Input<double?>? startTimeoutSeconds,

  /// Time in seconds to wait before forcefully stopping a container that does not exit normally.
  ///
  /// Fargate accepts 2 through 120 seconds. Managed Instances allows up to 86400 seconds. EC2 uses
  /// the container agent's timeout when this is omitted.
  ///
  /// Default - 30 seconds, or the EC2 container agent's configured stop timeout.
  final pulumi.Input<double?>? stopTimeoutSeconds,

  /// Namespaced kernel parameters to set in the container.
  ///
  /// Default - No system controls.
  ///
  /// For more information, see [System
  /// controls](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task_definition_parameters.html#container_definition_systemcontrols).
  final pulumi.Input<List<SystemControl>?>? systemControls,

  /// Linux resource limits. Explicit values override runtime defaults.
  ///
  /// Default - Runtime defaults.
  final pulumi.Input<List<Ulimit>?>? ulimits,

  /// The user that runs commands inside the container.
  ///
  /// The value can be a user name, user ID, or a user and group pair supported by the container
  /// operating system. This property is not supported for Windows containers.
  ///
  /// Default - The user configured in the container image, or the root user if the image does not
  /// configure one.
  final pulumi.Input<String?>? user,

  /// Whether ECS resolves image tags to digests so service tasks use a consistent image version.
  ///
  /// Default - true.
  final pulumi.Input<bool?>? versionConsistencyEnabled,

  /// Data volumes to mount from another container in the same task.
  ///
  /// Each entry identifies the source container and whether this container has read-only access to
  /// its volumes.
  ///
  /// Default - No inherited volumes.
  final pulumi.Input<List<VolumeFrom>?>? volumesFrom,

  /// The working directory in which commands run inside the container.
  ///
  /// Default - The working directory configured in the container image, or `/` if the image does not
  /// configure one.
  final pulumi.Input<String?>? workingDirectory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'command': ?command,
      'cpuUnits': ?cpuUnits,
      'credentialSpec':
          ?pulumi.Input.mapOptionalInputValue<
            FargateCredentialSpec,
            Map<String, dynamic>
          >(credentialSpec, (value) => value.toMap()),
      'dependsOn':
          ?pulumi.Input.mapOptionalInputValue<
            List<ContainerDependency>,
            List<Map<String, dynamic>>
          >(
            dependsOn,
            (value) =>
                pulumi.Input.encodeList<
                  ContainerDependency,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dockerLabels': ?dockerLabels,
      'entryPoint': ?entryPoint,
      'environment':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, EnvironmentVariable>,
            Map<String, Map<String, dynamic>>
          >(
            environment,
            (value) =>
                pulumi.Input.encodeMapValues<
                  EnvironmentVariable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'environmentFiles':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentFile>,
            List<Map<String, dynamic>>
          >(
            environmentFiles,
            (value) =>
                pulumi.Input.encodeList<EnvironmentFile, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'essential': ?essential,
      'gpuCount': ?gpuCount,
      'healthCheck':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerHealthCheck,
            Map<String, dynamic>
          >(healthCheck, (value) => value.toMap()),
      'image': image,
      'interactive': ?interactive,
      'linuxParameters':
          ?pulumi.Input.mapOptionalInputValue<
            LinuxParameters,
            Map<String, dynamic>
          >(linuxParameters, (value) => value.toMap()),
      'logging':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerLogging,
            Map<String, dynamic>
          >(logging, (value) => value.toMap()),
      'memoryMiB': ?memoryMiB,
      'memoryReservationMiB': ?memoryReservationMiB,
      'portMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<AwsvpcPortMapping>,
            List<Map<String, dynamic>>
          >(
            portMappings,
            (value) =>
                pulumi.Input.encodeList<
                  AwsvpcPortMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privileged': ?privileged,
      'pseudoTerminal': ?pseudoTerminal,
      'readonlyRootFilesystem': ?readonlyRootFilesystem,
      'startTimeoutSeconds': ?startTimeoutSeconds,
      'stopTimeoutSeconds': ?stopTimeoutSeconds,
      'systemControls':
          ?pulumi.Input.mapOptionalInputValue<
            List<SystemControl>,
            List<Map<String, dynamic>>
          >(
            systemControls,
            (value) =>
                pulumi.Input.encodeList<SystemControl, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'ulimits':
          ?pulumi.Input.mapOptionalInputValue<
            List<Ulimit>,
            List<Map<String, dynamic>>
          >(
            ulimits,
            (value) => pulumi.Input.encodeList<Ulimit, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'user': ?user,
      'versionConsistencyEnabled': ?versionConsistencyEnabled,
      'volumesFrom':
          ?pulumi.Input.mapOptionalInputValue<
            List<VolumeFrom>,
            List<Map<String, dynamic>>
          >(
            volumesFrom,
            (value) =>
                pulumi.Input.encodeList<VolumeFrom, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'workingDirectory': ?workingDirectory,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      command: pulumi.decodeOptionalInput(
        map['command'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cpuUnits: pulumi.decodeOptionalInput(
        map['cpuUnits'],
        pulumi.decodeNumber,
      ),
      credentialSpec: pulumi.decodeOptionalObjectInput(
        map['credentialSpec'],
        FargateCredentialSpec.fromMap,
      ),
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) => pulumi.decodeObjectList(value, ContainerDependency.fromMap),
      ),
      dockerLabels: pulumi.decodeOptionalInput(
        map['dockerLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      entryPoint: pulumi.decodeOptionalInput(
        map['entryPoint'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        (value) => pulumi.decodeObjectMap(value, EnvironmentVariable.fromMap),
      ),
      environmentFiles: pulumi.decodeOptionalInput(
        map['environmentFiles'],
        (value) => pulumi.decodeObjectList(value, EnvironmentFile.fromMap),
      ),
      essential: pulumi.decodeOptionalInput(
        map['essential'],
        pulumi.decodeBool,
      ),
      gpuCount: pulumi.decodeOptionalInput(
        map['gpuCount'],
        pulumi.decodeNumber,
      ),
      healthCheck: pulumi.decodeOptionalObjectInput(
        map['healthCheck'],
        ContainerHealthCheck.fromMap,
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      interactive: pulumi.decodeOptionalInput(
        map['interactive'],
        pulumi.decodeBool,
      ),
      linuxParameters: pulumi.decodeOptionalObjectInput(
        map['linuxParameters'],
        LinuxParameters.fromMap,
      ),
      logging: pulumi.decodeOptionalObjectInput(
        map['logging'],
        ContainerLogging.fromMap,
      ),
      memoryMiB: pulumi.decodeOptionalInput(
        map['memoryMiB'],
        pulumi.decodeNumber,
      ),
      memoryReservationMiB: pulumi.decodeOptionalInput(
        map['memoryReservationMiB'],
        pulumi.decodeNumber,
      ),
      portMappings: pulumi.decodeOptionalInput(
        map['portMappings'],
        (value) => pulumi.decodeObjectList(value, AwsvpcPortMapping.fromMap),
      ),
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
      startTimeoutSeconds: pulumi.decodeOptionalInput(
        map['startTimeoutSeconds'],
        pulumi.decodeNumber,
      ),
      stopTimeoutSeconds: pulumi.decodeOptionalInput(
        map['stopTimeoutSeconds'],
        pulumi.decodeNumber,
      ),
      systemControls: pulumi.decodeOptionalInput(
        map['systemControls'],
        (value) => pulumi.decodeObjectList(value, SystemControl.fromMap),
      ),
      ulimits: pulumi.decodeOptionalInput(
        map['ulimits'],
        (value) => pulumi.decodeObjectList(value, Ulimit.fromMap),
      ),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
      versionConsistencyEnabled: pulumi.decodeOptionalInput(
        map['versionConsistencyEnabled'],
        pulumi.decodeBool,
      ),
      volumesFrom: pulumi.decodeOptionalInput(
        map['volumesFrom'],
        (value) => pulumi.decodeObjectList(value, VolumeFrom.fromMap),
      ),
      workingDirectory: pulumi.decodeOptionalInput(
        map['workingDirectory'],
        pulumi.decodeString,
      ),
    );
  }
}
