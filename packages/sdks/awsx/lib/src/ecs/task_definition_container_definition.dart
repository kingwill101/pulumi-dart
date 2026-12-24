// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'task_definition_container_dependency.dart';
import 'task_definition_environment_file.dart';
import 'task_definition_firelens_configuration.dart';
import 'task_definition_health_check.dart';
import 'task_definition_host_entry.dart';
import 'task_definition_key_value_pair.dart';
import 'task_definition_linux_parameters.dart';
import 'task_definition_log_configuration.dart';
import 'task_definition_mount_point.dart';
import 'task_definition_port_mapping.dart';
import 'task_definition_repository_credentials.dart';
import 'task_definition_resource_requirement.dart';
import 'task_definition_secret.dart';
import 'task_definition_system_control.dart';
import 'task_definition_ulimit.dart';
import 'task_definition_volume_from.dart';

/// List of container definitions that are passed to the Docker daemon on a container instance
class const TaskDefinitionContainerDefinition({
  final pulumi.Input<List<String>?>? command,
  final pulumi.Input<int?>? cpu,
  final pulumi.Input<List<TaskDefinitionContainerDependency>?>? dependsOn,
  final pulumi.Input<bool?>? disableNetworking,
  final pulumi.Input<List<String>?>? dnsSearchDomains,
  final pulumi.Input<List<String>?>? dnsServers,
  final pulumi.Input<dynamic>? dockerLabels,
  final pulumi.Input<List<String>?>? dockerSecurityOptions,
  final pulumi.Input<List<String>?>? entryPoint,

  /// The environment variables to pass to a container
  final pulumi.Input<List<TaskDefinitionKeyValuePair>?>? environment,

  /// The list of one or more files that contain the environment variables to pass to a container
  final pulumi.Input<List<TaskDefinitionEnvironmentFile>?>? environmentFiles,
  final pulumi.Input<bool?>? essential,
  final pulumi.Input<List<TaskDefinitionHostEntry>?>? extraHosts,
  final pulumi.Input<TaskDefinitionFirelensConfiguration?>?
  firelensConfiguration,
  final pulumi.Input<TaskDefinitionHealthCheck?>? healthCheck,
  final pulumi.Input<String?>? hostname,

  /// The image used to start a container. This string is passed directly to the Docker daemon.
  required final pulumi.Input<String> image,
  final pulumi.Input<bool?>? interactive,
  final pulumi.Input<List<String>?>? links,
  final pulumi.Input<TaskDefinitionLinuxParameters?>? linuxParameters,
  final pulumi.Input<TaskDefinitionLogConfiguration?>? logConfiguration,

  /// The amount (in MiB) of memory to present to the container. If your container attempts to exceed the memory specified here, the container is killed.
  final pulumi.Input<int?>? memory,
  final pulumi.Input<int?>? memoryReservation,
  final pulumi.Input<List<TaskDefinitionMountPoint>?>? mountPoints,

  /// The name of a container. Up to 255 letters (uppercase and lowercase), numbers, hyphens, and underscores are allowed
  required final pulumi.Input<String> name,

  /// Port mappings allow containers to access ports on the host container instance to send or receive traffic.
  final pulumi.Input<List<TaskDefinitionPortMapping>?>? portMappings,
  final pulumi.Input<bool?>? privileged,
  final pulumi.Input<bool?>? pseudoTerminal,
  final pulumi.Input<bool?>? readonlyRootFilesystem,
  final pulumi.Input<TaskDefinitionRepositoryCredentials?>?
  repositoryCredentials,
  final pulumi.Input<List<TaskDefinitionResourceRequirement>?>?
  resourceRequirements,
  final pulumi.Input<List<TaskDefinitionSecret>?>? secrets,
  final pulumi.Input<int?>? startTimeout,
  final pulumi.Input<int?>? stopTimeout,
  final pulumi.Input<List<TaskDefinitionSystemControl>?>? systemControls,
  final pulumi.Input<List<TaskDefinitionUlimit>?>? ulimits,
  final pulumi.Input<String?>? user,
  final pulumi.Input<List<TaskDefinitionVolumeFrom>?>? volumesFrom,
  final pulumi.Input<String?>? workingDirectory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'command': ?command,
      'cpu': ?cpu,
      'dependsOn':
          ?pulumi.Input.mapOptionalInputValue<
            List<TaskDefinitionContainerDependency>,
            List<Map<String, dynamic>>
          >(
            dependsOn,
            (value) =>
                pulumi.Input.encodeList<
                  TaskDefinitionContainerDependency,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'disableNetworking': ?disableNetworking,
      'dnsSearchDomains': ?dnsSearchDomains,
      'dnsServers': ?dnsServers,
      'dockerLabels': ?dockerLabels,
      'dockerSecurityOptions': ?dockerSecurityOptions,
      'entryPoint': ?entryPoint,
      'environment':
          ?pulumi.Input.mapOptionalInputValue<
            List<TaskDefinitionKeyValuePair>,
            List<Map<String, dynamic>>
          >(
            environment,
            (value) =>
                pulumi.Input.encodeList<
                  TaskDefinitionKeyValuePair,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'environmentFiles':
          ?pulumi.Input.mapOptionalInputValue<
            List<TaskDefinitionEnvironmentFile>,
            List<Map<String, dynamic>>
          >(
            environmentFiles,
            (value) =>
                pulumi.Input.encodeList<
                  TaskDefinitionEnvironmentFile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'essential': ?essential,
      'extraHosts':
          ?pulumi.Input.mapOptionalInputValue<
            List<TaskDefinitionHostEntry>,
            List<Map<String, dynamic>>
          >(
            extraHosts,
            (value) =>
                pulumi.Input.encodeList<
                  TaskDefinitionHostEntry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'firelensConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TaskDefinitionFirelensConfiguration,
            Map<String, dynamic>
          >(firelensConfiguration, (value) => value.toMap()),
      'healthCheck':
          ?pulumi.Input.mapOptionalInputValue<
            TaskDefinitionHealthCheck,
            Map<String, dynamic>
          >(healthCheck, (value) => value.toMap()),
      'hostname': ?hostname,
      'image': image,
      'interactive': ?interactive,
      'links': ?links,
      'linuxParameters':
          ?pulumi.Input.mapOptionalInputValue<
            TaskDefinitionLinuxParameters,
            Map<String, dynamic>
          >(linuxParameters, (value) => value.toMap()),
      'logConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TaskDefinitionLogConfiguration,
            Map<String, dynamic>
          >(logConfiguration, (value) => value.toMap()),
      'memory': ?memory,
      'memoryReservation': ?memoryReservation,
      'mountPoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<TaskDefinitionMountPoint>,
            List<Map<String, dynamic>>
          >(
            mountPoints,
            (value) =>
                pulumi.Input.encodeList<
                  TaskDefinitionMountPoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'portMappings':
          ?pulumi.Input.mapOptionalInputValue<
            List<TaskDefinitionPortMapping>,
            List<Map<String, dynamic>>
          >(
            portMappings,
            (value) =>
                pulumi.Input.encodeList<
                  TaskDefinitionPortMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privileged': ?privileged,
      'pseudoTerminal': ?pseudoTerminal,
      'readonlyRootFilesystem': ?readonlyRootFilesystem,
      'repositoryCredentials':
          ?pulumi.Input.mapOptionalInputValue<
            TaskDefinitionRepositoryCredentials,
            Map<String, dynamic>
          >(repositoryCredentials, (value) => value.toMap()),
      'resourceRequirements':
          ?pulumi.Input.mapOptionalInputValue<
            List<TaskDefinitionResourceRequirement>,
            List<Map<String, dynamic>>
          >(
            resourceRequirements,
            (value) =>
                pulumi.Input.encodeList<
                  TaskDefinitionResourceRequirement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secrets':
          ?pulumi.Input.mapOptionalInputValue<
            List<TaskDefinitionSecret>,
            List<Map<String, dynamic>>
          >(
            secrets,
            (value) =>
                pulumi.Input.encodeList<
                  TaskDefinitionSecret,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'startTimeout': ?startTimeout,
      'stopTimeout': ?stopTimeout,
      'systemControls':
          ?pulumi.Input.mapOptionalInputValue<
            List<TaskDefinitionSystemControl>,
            List<Map<String, dynamic>>
          >(
            systemControls,
            (value) =>
                pulumi.Input.encodeList<
                  TaskDefinitionSystemControl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ulimits':
          ?pulumi.Input.mapOptionalInputValue<
            List<TaskDefinitionUlimit>,
            List<Map<String, dynamic>>
          >(
            ulimits,
            (value) =>
                pulumi.Input.encodeList<
                  TaskDefinitionUlimit,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'user': ?user,
      'volumesFrom':
          ?pulumi.Input.mapOptionalInputValue<
            List<TaskDefinitionVolumeFrom>,
            List<Map<String, dynamic>>
          >(
            volumesFrom,
            (value) =>
                pulumi.Input.encodeList<
                  TaskDefinitionVolumeFrom,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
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
      cpu: pulumi.decodeOptionalInput(map['cpu'], pulumi.decodeInt),
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) => pulumi.decodeObjectList(
          value,
          TaskDefinitionContainerDependency.fromMap,
        ),
      ),
      disableNetworking: pulumi.decodeOptionalInput(
        map['disableNetworking'],
        pulumi.decodeBool,
      ),
      dnsSearchDomains: pulumi.decodeOptionalInput(
        map['dnsSearchDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dnsServers: pulumi.decodeOptionalInput(
        map['dnsServers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dockerLabels: pulumi.decodeOptionalInput(
        map['dockerLabels'],
        (value) => value,
      ),
      dockerSecurityOptions: pulumi.decodeOptionalInput(
        map['dockerSecurityOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      entryPoint: pulumi.decodeOptionalInput(
        map['entryPoint'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      environment: pulumi.decodeOptionalInput(
        map['environment'],
        (value) =>
            pulumi.decodeObjectList(value, TaskDefinitionKeyValuePair.fromMap),
      ),
      environmentFiles: pulumi.decodeOptionalInput(
        map['environmentFiles'],
        (value) => pulumi.decodeObjectList(
          value,
          TaskDefinitionEnvironmentFile.fromMap,
        ),
      ),
      essential: pulumi.decodeOptionalInput(
        map['essential'],
        pulumi.decodeBool,
      ),
      extraHosts: pulumi.decodeOptionalInput(
        map['extraHosts'],
        (value) =>
            pulumi.decodeObjectList(value, TaskDefinitionHostEntry.fromMap),
      ),
      firelensConfiguration: pulumi.decodeOptionalObjectInput(
        map['firelensConfiguration'],
        TaskDefinitionFirelensConfiguration.fromMap,
      ),
      healthCheck: pulumi.decodeOptionalObjectInput(
        map['healthCheck'],
        TaskDefinitionHealthCheck.fromMap,
      ),
      hostname: pulumi.decodeOptionalInput(
        map['hostname'],
        pulumi.decodeString,
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      interactive: pulumi.decodeOptionalInput(
        map['interactive'],
        pulumi.decodeBool,
      ),
      links: pulumi.decodeOptionalInput(
        map['links'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      linuxParameters: pulumi.decodeOptionalObjectInput(
        map['linuxParameters'],
        TaskDefinitionLinuxParameters.fromMap,
      ),
      logConfiguration: pulumi.decodeOptionalObjectInput(
        map['logConfiguration'],
        TaskDefinitionLogConfiguration.fromMap,
      ),
      memory: pulumi.decodeOptionalInput(map['memory'], pulumi.decodeInt),
      memoryReservation: pulumi.decodeOptionalInput(
        map['memoryReservation'],
        pulumi.decodeInt,
      ),
      mountPoints: pulumi.decodeOptionalInput(
        map['mountPoints'],
        (value) =>
            pulumi.decodeObjectList(value, TaskDefinitionMountPoint.fromMap),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      portMappings: pulumi.decodeOptionalInput(
        map['portMappings'],
        (value) =>
            pulumi.decodeObjectList(value, TaskDefinitionPortMapping.fromMap),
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
      repositoryCredentials: pulumi.decodeOptionalObjectInput(
        map['repositoryCredentials'],
        TaskDefinitionRepositoryCredentials.fromMap,
      ),
      resourceRequirements: pulumi.decodeOptionalInput(
        map['resourceRequirements'],
        (value) => pulumi.decodeObjectList(
          value,
          TaskDefinitionResourceRequirement.fromMap,
        ),
      ),
      secrets: pulumi.decodeOptionalInput(
        map['secrets'],
        (value) => pulumi.decodeObjectList(value, TaskDefinitionSecret.fromMap),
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
        (value) =>
            pulumi.decodeObjectList(value, TaskDefinitionSystemControl.fromMap),
      ),
      ulimits: pulumi.decodeOptionalInput(
        map['ulimits'],
        (value) => pulumi.decodeObjectList(value, TaskDefinitionUlimit.fromMap),
      ),
      user: pulumi.decodeOptionalInput(map['user'], pulumi.decodeString),
      volumesFrom: pulumi.decodeOptionalInput(
        map['volumesFrom'],
        (value) =>
            pulumi.decodeObjectList(value, TaskDefinitionVolumeFrom.fromMap),
      ),
      workingDirectory: pulumi.decodeOptionalInput(
        map['workingDirectory'],
        pulumi.decodeString,
      ),
    );
  }
}
