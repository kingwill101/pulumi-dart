// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_job_definition_node_property_node_range_property_container_environment.dart';
import 'get_job_definition_node_property_node_range_property_container_ephemeral_storage.dart';
import 'get_job_definition_node_property_node_range_property_container_fargate_platform_configuration.dart';
import 'get_job_definition_node_property_node_range_property_container_linux_parameter.dart';
import 'get_job_definition_node_property_node_range_property_container_log_configuration.dart';
import 'get_job_definition_node_property_node_range_property_container_mount_point.dart';
import 'get_job_definition_node_property_node_range_property_container_network_configuration.dart';
import 'get_job_definition_node_property_node_range_property_container_resource_requirement.dart';
import 'get_job_definition_node_property_node_range_property_container_runtime_platform.dart';
import 'get_job_definition_node_property_node_range_property_container_secret.dart';
import 'get_job_definition_node_property_node_range_property_container_ulimit.dart';
import 'get_job_definition_node_property_node_range_property_container_volume.dart';

class const GetJobDefinitionNodePropertyNodeRangePropertyContainer({
  /// Command that's passed to the container.
  required final pulumi.Input<List<String>> commands,

  /// Environment variables to pass to a container. See `environment` below.
  required final pulumi.Input<
    List<GetJobDefinitionNodePropertyNodeRangePropertyContainerEnvironment>
  >
  environments,

  /// Amount of ephemeral storage to allocate for the task. This parameter is used to expand the total amount of ephemeral storage available, beyond the default amount, for tasks hosted on AWS Fargate. See `ephemeralStorage` below.
  required final pulumi.Input<
    List<GetJobDefinitionNodePropertyNodeRangePropertyContainerEphemeralStorage>
  >
  ephemeralStorages,

  /// ARN of the execution role that AWS Batch can assume. For jobs that run on Fargate resources, you must provide an execution role.
  required final pulumi.Input<String> executionRoleArn,

  /// Platform configuration for jobs that are running on Fargate resources. Jobs that are running on EC2 resources must not specify this parameter. See `fargatePlatformConfiguration` below.
  required final pulumi.Input<
    List<
      GetJobDefinitionNodePropertyNodeRangePropertyContainerFargatePlatformConfiguration
    >
  >
  fargatePlatformConfigurations,

  /// Image used to start a container.
  required final pulumi.Input<String> image,

  /// Instance type to use for a multi-node parallel job.
  required final pulumi.Input<String> instanceType,

  /// ARN of the IAM role that the container can assume for AWS permissions.
  required final pulumi.Input<String> jobRoleArn,

  /// Linux-specific modifications that are applied to the container. See `linuxParameters` below.
  required final pulumi.Input<
    List<GetJobDefinitionNodePropertyNodeRangePropertyContainerLinuxParameter>
  >
  linuxParameters,

  /// Log configuration specification for the container. See `logConfiguration` below.
  required final pulumi.Input<
    List<GetJobDefinitionNodePropertyNodeRangePropertyContainerLogConfiguration>
  >
  logConfigurations,

  /// Mount points for data volumes in your container. See `mountPoints` below.
  required final pulumi.Input<
    List<GetJobDefinitionNodePropertyNodeRangePropertyContainerMountPoint>
  >
  mountPoints,

  /// Network configuration for jobs that are running on Fargate resources. See `networkConfiguration` below.
  required final pulumi.Input<
    List<
      GetJobDefinitionNodePropertyNodeRangePropertyContainerNetworkConfiguration
    >
  >
  networkConfigurations,

  /// When this parameter is true, the container is given elevated permissions on the host container instance (similar to the root user).
  required final pulumi.Input<bool> privileged,

  /// When this parameter is true, the container is given read-only access to its root file system.
  required final pulumi.Input<bool> readonlyRootFilesystem,

  /// Type and amount of resources to assign to a container. See `resourceRequirements` below.
  required final pulumi.Input<
    List<
      GetJobDefinitionNodePropertyNodeRangePropertyContainerResourceRequirement
    >
  >
  resourceRequirements,

  /// Compute environment architecture for AWS Batch jobs on Fargate. See `runtimePlatform` below.
  required final pulumi.Input<
    List<GetJobDefinitionNodePropertyNodeRangePropertyContainerRuntimePlatform>
  >
  runtimePlatforms,

  /// Secrets for the container. See `secrets` below.
  required final pulumi.Input<
    List<GetJobDefinitionNodePropertyNodeRangePropertyContainerSecret>
  >
  secrets,

  /// List of ulimits to set in the container. See `ulimits` below.
  required final pulumi.Input<
    List<GetJobDefinitionNodePropertyNodeRangePropertyContainerUlimit>
  >
  ulimits,

  /// User name to use inside the container.
  required final pulumi.Input<String> user,

  /// List of data volumes used in a job. See `volumes` below.
  required final pulumi.Input<
    List<GetJobDefinitionNodePropertyNodeRangePropertyContainerVolume>
  >
  volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'commands': commands,
      'environments':
          pulumi.Input.mapInputValue<
            List<
              GetJobDefinitionNodePropertyNodeRangePropertyContainerEnvironment
            >,
            List<Map<String, dynamic>>
          >(
            environments,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionNodePropertyNodeRangePropertyContainerEnvironment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ephemeralStorages':
          pulumi.Input.mapInputValue<
            List<
              GetJobDefinitionNodePropertyNodeRangePropertyContainerEphemeralStorage
            >,
            List<Map<String, dynamic>>
          >(
            ephemeralStorages,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionNodePropertyNodeRangePropertyContainerEphemeralStorage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'executionRoleArn': executionRoleArn,
      'fargatePlatformConfigurations':
          pulumi.Input.mapInputValue<
            List<
              GetJobDefinitionNodePropertyNodeRangePropertyContainerFargatePlatformConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            fargatePlatformConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionNodePropertyNodeRangePropertyContainerFargatePlatformConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image': image,
      'instanceType': instanceType,
      'jobRoleArn': jobRoleArn,
      'linuxParameters':
          pulumi.Input.mapInputValue<
            List<
              GetJobDefinitionNodePropertyNodeRangePropertyContainerLinuxParameter
            >,
            List<Map<String, dynamic>>
          >(
            linuxParameters,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionNodePropertyNodeRangePropertyContainerLinuxParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'logConfigurations':
          pulumi.Input.mapInputValue<
            List<
              GetJobDefinitionNodePropertyNodeRangePropertyContainerLogConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            logConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionNodePropertyNodeRangePropertyContainerLogConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'mountPoints':
          pulumi.Input.mapInputValue<
            List<
              GetJobDefinitionNodePropertyNodeRangePropertyContainerMountPoint
            >,
            List<Map<String, dynamic>>
          >(
            mountPoints,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionNodePropertyNodeRangePropertyContainerMountPoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'networkConfigurations':
          pulumi.Input.mapInputValue<
            List<
              GetJobDefinitionNodePropertyNodeRangePropertyContainerNetworkConfiguration
            >,
            List<Map<String, dynamic>>
          >(
            networkConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionNodePropertyNodeRangePropertyContainerNetworkConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'privileged': privileged,
      'readonlyRootFilesystem': readonlyRootFilesystem,
      'resourceRequirements':
          pulumi.Input.mapInputValue<
            List<
              GetJobDefinitionNodePropertyNodeRangePropertyContainerResourceRequirement
            >,
            List<Map<String, dynamic>>
          >(
            resourceRequirements,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionNodePropertyNodeRangePropertyContainerResourceRequirement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'runtimePlatforms':
          pulumi.Input.mapInputValue<
            List<
              GetJobDefinitionNodePropertyNodeRangePropertyContainerRuntimePlatform
            >,
            List<Map<String, dynamic>>
          >(
            runtimePlatforms,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionNodePropertyNodeRangePropertyContainerRuntimePlatform,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secrets':
          pulumi.Input.mapInputValue<
            List<GetJobDefinitionNodePropertyNodeRangePropertyContainerSecret>,
            List<Map<String, dynamic>>
          >(
            secrets,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionNodePropertyNodeRangePropertyContainerSecret,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ulimits':
          pulumi.Input.mapInputValue<
            List<GetJobDefinitionNodePropertyNodeRangePropertyContainerUlimit>,
            List<Map<String, dynamic>>
          >(
            ulimits,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionNodePropertyNodeRangePropertyContainerUlimit,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'user': user,
      'volumes':
          pulumi.Input.mapInputValue<
            List<GetJobDefinitionNodePropertyNodeRangePropertyContainerVolume>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobDefinitionNodePropertyNodeRangePropertyContainerVolume,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      commands: pulumi.decodeInput(
        map['commands'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      environments: pulumi.decodeInput(
        map['environments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionNodePropertyNodeRangePropertyContainerEnvironment
              .fromMap,
        ),
      ),
      ephemeralStorages: pulumi.decodeInput(
        map['ephemeralStorages'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionNodePropertyNodeRangePropertyContainerEphemeralStorage
              .fromMap,
        ),
      ),
      executionRoleArn: pulumi.decodeInput(
        map['executionRoleArn'],
        pulumi.decodeString,
      ),
      fargatePlatformConfigurations: pulumi.decodeInput(
        map['fargatePlatformConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionNodePropertyNodeRangePropertyContainerFargatePlatformConfiguration
              .fromMap,
        ),
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      jobRoleArn: pulumi.decodeInput(map['jobRoleArn'], pulumi.decodeString),
      linuxParameters: pulumi.decodeInput(
        map['linuxParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionNodePropertyNodeRangePropertyContainerLinuxParameter
              .fromMap,
        ),
      ),
      logConfigurations: pulumi.decodeInput(
        map['logConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionNodePropertyNodeRangePropertyContainerLogConfiguration
              .fromMap,
        ),
      ),
      mountPoints: pulumi.decodeInput(
        map['mountPoints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionNodePropertyNodeRangePropertyContainerMountPoint
              .fromMap,
        ),
      ),
      networkConfigurations: pulumi.decodeInput(
        map['networkConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionNodePropertyNodeRangePropertyContainerNetworkConfiguration
              .fromMap,
        ),
      ),
      privileged: pulumi.decodeInput(map['privileged'], pulumi.decodeBool),
      readonlyRootFilesystem: pulumi.decodeInput(
        map['readonlyRootFilesystem'],
        pulumi.decodeBool,
      ),
      resourceRequirements: pulumi.decodeInput(
        map['resourceRequirements'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionNodePropertyNodeRangePropertyContainerResourceRequirement
              .fromMap,
        ),
      ),
      runtimePlatforms: pulumi.decodeInput(
        map['runtimePlatforms'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionNodePropertyNodeRangePropertyContainerRuntimePlatform
              .fromMap,
        ),
      ),
      secrets: pulumi.decodeInput(
        map['secrets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionNodePropertyNodeRangePropertyContainerSecret.fromMap,
        ),
      ),
      ulimits: pulumi.decodeInput(
        map['ulimits'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionNodePropertyNodeRangePropertyContainerUlimit.fromMap,
        ),
      ),
      user: pulumi.decodeInput(map['user'], pulumi.decodeString),
      volumes: pulumi.decodeInput(
        map['volumes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobDefinitionNodePropertyNodeRangePropertyContainerVolume.fromMap,
        ),
      ),
    );
  }
}
