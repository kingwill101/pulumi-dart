// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_task_definition_ephemeral_storage.dart';
import 'get_task_definition_placement_constraint.dart';
import 'get_task_definition_proxy_configuration.dart';
import 'get_task_definition_runtime_platform.dart';
import 'get_task_definition_volume.dart';

/// Result data returned by getTaskDefinition.
class const GetTaskDefinitionResult({
  /// ARN of the task definition.
  final String? arn,

  /// ARN of the Task Definition with the trailing `revision` removed. This may be useful for situations where the latest task definition is always desired. If a revision isn't specified, the latest ACTIVE revision is used. See the [AWS documentation](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_StartTask.html#ECS-StartTask-request-taskDefinition) for details.
  final String? arnWithoutRevision,

  /// List of valid [container definitions](http://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_ContainerDefinition.html) provided as a single valid JSON document. Please note that you should only provide values that are part of the container definition document. For a detailed description of what parameters are available, see the [Task Definition Parameters](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task_definition_parameters.html) section from the official [Developer Guide](https://docs.aws.amazon.com/AmazonECS/latest/developerguide).
  final String? containerDefinitions,

  /// Number of CPU units used by the task. If the `requiresCompatibilities` is `FARGATE` this field is required.
  final String? cpu,

  /// Enables fault injection and allows for fault injection requests to be accepted from the task's containers. Default is `false`.
  final bool? enableFaultInjection,

  /// Amount of ephemeral storage to allocate for the task. This parameter is used to expand the total amount of ephemeral storage available, beyond the default amount, for tasks hosted on AWS Fargate. See `ephemeralStorage` Block.
  final List<GetTaskDefinitionEphemeralStorage>? ephemeralStorages,

  /// ARN of the task execution role that the Amazon ECS container agent and the Docker daemon can assume.
  final String? executionRoleArn,

  /// Unique name for your task definition.
  /// The following arguments are optional:
  final String? family,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// IPC resource namespace to be used for the containers in the task The valid values are `host`, `task`, and `none`.
  final String? ipcMode,

  /// Amount (in MiB) of memory used by the task. If the `requiresCompatibilities` is `FARGATE` this field is required.
  final String? memory,

  /// Docker networking mode to use for the containers in the task. Valid values are `none`, `bridge`, `awsvpc`, and `host`.
  final String? networkMode,

  /// Process namespace to use for the containers in the task. The valid values are `host` and `task`.
  final String? pidMode,

  /// Configuration block for rules that are taken into consideration during task placement. Maximum number of `placementConstraints` is `10`. See `placementConstraints` Block.
  final List<GetTaskDefinitionPlacementConstraint>? placementConstraints,

  /// Configuration block for the App Mesh proxy. See `proxyConfiguration` Block.
  final List<GetTaskDefinitionProxyConfiguration>? proxyConfigurations,
  final String? region,

  /// Set of launch types required by the task. The valid values are `EC2` and `FARGATE`.
  final List<String>? requiresCompatibilities,

  /// Revision of the task in a particular family.
  final int? revision,

  /// Configuration block for runtimePlatform that containers in your task may use.
  final List<GetTaskDefinitionRuntimePlatform>? runtimePlatforms,

  /// Status of the task definition.
  final String? status,
  final String? taskDefinition,

  /// ARN of IAM role that allows your Amazon ECS container task to make calls to other AWS services.
  final String? taskRoleArn,

  /// Configuration block for volumes that containers in your task may use. See `volume` Block for details.
  final List<GetTaskDefinitionVolume>? volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'arnWithoutRevision': ?arnWithoutRevision,
      'containerDefinitions': ?containerDefinitions,
      'cpu': ?cpu,
      'enableFaultInjection': ?enableFaultInjection,
      'ephemeralStorages': ?switch (ephemeralStorages) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTaskDefinitionEphemeralStorage,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'executionRoleArn': ?executionRoleArn,
      'family': ?family,
      'id': ?id,
      'ipcMode': ?ipcMode,
      'memory': ?memory,
      'networkMode': ?networkMode,
      'pidMode': ?pidMode,
      'placementConstraints': ?switch (placementConstraints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTaskDefinitionPlacementConstraint,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'proxyConfigurations': ?switch (proxyConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTaskDefinitionProxyConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      'requiresCompatibilities': ?requiresCompatibilities,
      'revision': ?revision,
      'runtimePlatforms': ?switch (runtimePlatforms) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTaskDefinitionRuntimePlatform,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'status': ?status,
      'taskDefinition': ?taskDefinition,
      'taskRoleArn': ?taskRoleArn,
      'volumes': ?switch (volumes) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetTaskDefinitionVolume,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      arnWithoutRevision: pulumi.decodeOptional(
        map['arnWithoutRevision'],
        pulumi.decodeString,
      ),
      containerDefinitions: pulumi.decodeOptional(
        map['containerDefinitions'],
        pulumi.decodeString,
      ),
      cpu: pulumi.decodeOptional(map['cpu'], pulumi.decodeString),
      enableFaultInjection: pulumi.decodeOptional(
        map['enableFaultInjection'],
        pulumi.decodeBool,
      ),
      ephemeralStorages: pulumi.decodeOptional(
        map['ephemeralStorages'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTaskDefinitionEphemeralStorage.fromMap,
        ),
      ),
      executionRoleArn: pulumi.decodeOptional(
        map['executionRoleArn'],
        pulumi.decodeString,
      ),
      family: pulumi.decodeOptional(map['family'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipcMode: pulumi.decodeOptional(map['ipcMode'], pulumi.decodeString),
      memory: pulumi.decodeOptional(map['memory'], pulumi.decodeString),
      networkMode: pulumi.decodeOptional(
        map['networkMode'],
        pulumi.decodeString,
      ),
      pidMode: pulumi.decodeOptional(map['pidMode'], pulumi.decodeString),
      placementConstraints: pulumi.decodeOptional(
        map['placementConstraints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTaskDefinitionPlacementConstraint.fromMap,
        ),
      ),
      proxyConfigurations: pulumi.decodeOptional(
        map['proxyConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTaskDefinitionProxyConfiguration.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      requiresCompatibilities: pulumi.decodeOptional(
        map['requiresCompatibilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      revision: pulumi.decodeOptional(map['revision'], pulumi.decodeInt),
      runtimePlatforms: pulumi.decodeOptional(
        map['runtimePlatforms'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTaskDefinitionRuntimePlatform.fromMap,
        ),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      taskDefinition: pulumi.decodeOptional(
        map['taskDefinition'],
        pulumi.decodeString,
      ),
      taskRoleArn: pulumi.decodeOptional(
        map['taskRoleArn'],
        pulumi.decodeString,
      ),
      volumes: pulumi.decodeOptional(
        map['volumes'],
        (value) =>
            pulumi.decodeObjectList(value, GetTaskDefinitionVolume.fromMap),
      ),
    );
  }
}
