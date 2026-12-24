// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'task_definition_ephemeral_storage.dart';
import 'task_definition_placement_constraint.dart';
import 'task_definition_proxy_configuration.dart';
import 'task_definition_runtime_platform.dart';
import 'task_definition_volume.dart';

/// Input properties used for looking up and filtering TaskDefinition resources.
class const TaskDefinitionState({
  /// Full ARN of the Task Definition (including both `family` and `revision`).
  final pulumi.Input<String?>? arn,

  /// ARN of the Task Definition with the trailing `revision` removed. This may be useful for situations where the latest task definition is always desired. If a revision isn't specified, the latest ACTIVE revision is used. See the [AWS documentation](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_StartTask.html#ECS-StartTask-request-taskDefinition) for details.
  final pulumi.Input<String?>? arnWithoutRevision,

  /// List of valid [container definitions](http://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_ContainerDefinition.html) provided as a single valid JSON document. Please note that you should only provide values that are part of the container definition document. For a detailed description of what parameters are available, see the [Task Definition Parameters](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/task_definition_parameters.html) section from the official [Developer Guide](https://docs.aws.amazon.com/AmazonECS/latest/developerguide).
  final pulumi.Input<String?>? containerDefinitions,

  /// Number of CPU units used by the task. If the `requiresCompatibilities` is `FARGATE` this field is required.
  final pulumi.Input<String?>? cpu,

  /// Enables fault injection and allows for fault injection requests to be accepted from the task's containers. Default is `false`.
  final pulumi.Input<bool?>? enableFaultInjection,

  /// Amount of ephemeral storage to allocate for the task. This parameter is used to expand the total amount of ephemeral storage available, beyond the default amount, for tasks hosted on AWS Fargate. See Ephemeral Storage.
  final pulumi.Input<TaskDefinitionEphemeralStorage?>? ephemeralStorage,

  /// ARN of the task execution role that the Amazon ECS container agent and the Docker daemon can assume.
  final pulumi.Input<String?>? executionRoleArn,

  /// Unique name for your task definition.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? family,

  /// IPC resource namespace to be used for the containers in the task. Valid values: `host`, `task`, `none`.
  final pulumi.Input<String?>? ipcMode,

  /// Amount (in MiB) of memory used by the task. If the `requiresCompatibilities` is `FARGATE` this field is required.
  final pulumi.Input<String?>? memory,

  /// Docker networking mode to use for the containers in the task. Valid values: `awsvpc`, `bridge`, `host`, and `none`.
  final pulumi.Input<String?>? networkMode,

  /// Process namespace to use for the containers in the task. Valid values: host`, `task`.
  final pulumi.Input<String?>? pidMode,

  /// Configuration block for rules that are taken into consideration during task placement. Maximum number of `placementConstraints` is `10`. Detailed below.
  final pulumi.Input<List<TaskDefinitionPlacementConstraint>?>?
  placementConstraints,

  /// Configuration block for the App Mesh proxy. Detailed below.
  final pulumi.Input<TaskDefinitionProxyConfiguration?>? proxyConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Set of launch types required by the task. Valid values: `EC2`, `EXTERNAL`, `FARGATE`, `MANAGED_INSTANCES`.
  final pulumi.Input<List<String>?>? requiresCompatibilities,

  /// Revision of the task in a particular family.
  final pulumi.Input<int?>? revision,

  /// Configuration block for runtimePlatform that containers in your task may use.
  final pulumi.Input<TaskDefinitionRuntimePlatform?>? runtimePlatform,

  /// Whether to retain the old revision when the resource is destroyed or replacement is necessary. Default is `false`.
  final pulumi.Input<bool?>? skipDestroy,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// ARN of IAM role that allows your Amazon ECS container task to make calls to other AWS services.
  final pulumi.Input<String?>? taskRoleArn,

  /// Whether should track latest `ACTIVE` task definition on AWS or the one created with the resource stored in state. Default is `false`. Useful in the event the task definition is modified outside of this resource.
  final pulumi.Input<bool?>? trackLatest,

  /// Repeatable configuration block for volumes that containers in your task may use. Detailed below.
  ///
  /// &gt; **NOTE:** Proper escaping is required for JSON field values containing quotes (`"`) such as `environment` values. If directly setting the JSON, they should be escaped as `\"` in the JSON,  e.g., `"value": "I \"love\" escaped quotes"`. If using a variable value, they should be escaped as `\\\"` in the variable, e.g., `value = "I \\\"love\\\" escaped quotes"` in the variable and `"value": "${var.myvariable}"` in the JSON.
  ///
  /// &gt; **Note:** Fault injection only works with tasks using the `awsvpc` or `host` network modes. Fault injection isn't available on Windows.
  final pulumi.Input<List<TaskDefinitionVolume>?>? volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'arnWithoutRevision': ?arnWithoutRevision,
      'containerDefinitions': ?containerDefinitions,
      'cpu': ?cpu,
      'enableFaultInjection': ?enableFaultInjection,
      'ephemeralStorage':
          ?pulumi.Input.mapOptionalInputValue<
            TaskDefinitionEphemeralStorage,
            Map<String, dynamic>
          >(ephemeralStorage, (value) => value.toMap()),
      'executionRoleArn': ?executionRoleArn,
      'family': ?family,
      'ipcMode': ?ipcMode,
      'memory': ?memory,
      'networkMode': ?networkMode,
      'pidMode': ?pidMode,
      'placementConstraints':
          ?pulumi.Input.mapOptionalInputValue<
            List<TaskDefinitionPlacementConstraint>,
            List<Map<String, dynamic>>
          >(
            placementConstraints,
            (value) =>
                pulumi.Input.encodeList<
                  TaskDefinitionPlacementConstraint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'proxyConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            TaskDefinitionProxyConfiguration,
            Map<String, dynamic>
          >(proxyConfiguration, (value) => value.toMap()),
      'region': ?region,
      'requiresCompatibilities': ?requiresCompatibilities,
      'revision': ?revision,
      'runtimePlatform':
          ?pulumi.Input.mapOptionalInputValue<
            TaskDefinitionRuntimePlatform,
            Map<String, dynamic>
          >(runtimePlatform, (value) => value.toMap()),
      'skipDestroy': ?skipDestroy,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'taskRoleArn': ?taskRoleArn,
      'trackLatest': ?trackLatest,
      'volumes':
          ?pulumi.Input.mapOptionalInputValue<
            List<TaskDefinitionVolume>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<
                  TaskDefinitionVolume,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      arnWithoutRevision: pulumi.decodeOptionalInput(
        map['arnWithoutRevision'],
        pulumi.decodeString,
      ),
      containerDefinitions: pulumi.decodeOptionalInput(
        map['containerDefinitions'],
        pulumi.decodeString,
      ),
      cpu: pulumi.decodeOptionalInput(map['cpu'], pulumi.decodeString),
      enableFaultInjection: pulumi.decodeOptionalInput(
        map['enableFaultInjection'],
        pulumi.decodeBool,
      ),
      ephemeralStorage: pulumi.decodeOptionalObjectInput(
        map['ephemeralStorage'],
        TaskDefinitionEphemeralStorage.fromMap,
      ),
      executionRoleArn: pulumi.decodeOptionalInput(
        map['executionRoleArn'],
        pulumi.decodeString,
      ),
      family: pulumi.decodeOptionalInput(map['family'], pulumi.decodeString),
      ipcMode: pulumi.decodeOptionalInput(map['ipcMode'], pulumi.decodeString),
      memory: pulumi.decodeOptionalInput(map['memory'], pulumi.decodeString),
      networkMode: pulumi.decodeOptionalInput(
        map['networkMode'],
        pulumi.decodeString,
      ),
      pidMode: pulumi.decodeOptionalInput(map['pidMode'], pulumi.decodeString),
      placementConstraints: pulumi.decodeOptionalInput(
        map['placementConstraints'],
        (value) => pulumi.decodeObjectList(
          value,
          TaskDefinitionPlacementConstraint.fromMap,
        ),
      ),
      proxyConfiguration: pulumi.decodeOptionalObjectInput(
        map['proxyConfiguration'],
        TaskDefinitionProxyConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      requiresCompatibilities: pulumi.decodeOptionalInput(
        map['requiresCompatibilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      revision: pulumi.decodeOptionalInput(map['revision'], pulumi.decodeInt),
      runtimePlatform: pulumi.decodeOptionalObjectInput(
        map['runtimePlatform'],
        TaskDefinitionRuntimePlatform.fromMap,
      ),
      skipDestroy: pulumi.decodeOptionalInput(
        map['skipDestroy'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      taskRoleArn: pulumi.decodeOptionalInput(
        map['taskRoleArn'],
        pulumi.decodeString,
      ),
      trackLatest: pulumi.decodeOptionalInput(
        map['trackLatest'],
        pulumi.decodeBool,
      ),
      volumes: pulumi.decodeOptionalInput(
        map['volumes'],
        (value) => pulumi.decodeObjectList(value, TaskDefinitionVolume.fromMap),
      ),
    );
  }
}
