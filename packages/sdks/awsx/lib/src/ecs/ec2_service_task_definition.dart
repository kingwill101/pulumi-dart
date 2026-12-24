// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../awsx/default_log_group.dart';
import '../awsx/default_role_with_policy.dart';
import 'task_definition_container_definition.dart';

import 'package:pulumi_aws/ecs.dart' as pulumi_aws_ecs;

/// Create a TaskDefinition resource with the given unique name, arguments, and options.
/// Creates required log-group and task & execution roles.
/// Presents required Service load balancers if target group included in port mappings.
class const EC2ServiceTaskDefinition({
  /// Single container to make a TaskDefinition from.  Useful for simple cases where there aren't
  /// multiple containers, especially when creating a TaskDefinition to call [run] on.
  ///
  /// Either [container] or [containers] must be provided.
  final pulumi.Input<TaskDefinitionContainerDefinition?>? container,

  /// All the containers to make a TaskDefinition from.  Useful when creating a Service that will
  /// contain many containers within.
  ///
  /// Either [container] or [containers] must be provided.
  final pulumi.Input<Map<String, TaskDefinitionContainerDefinition>?>?
  containers,

  /// The number of cpu units used by the task. If not provided, a default will be computed based on the cumulative needs specified by [containerDefinitions]
  final pulumi.Input<String?>? cpu,

  /// Enables fault injection and allows for fault injection requests to be accepted from the task's containers. Default is `false`.
  final pulumi.Input<bool?>? enableFaultInjection,

  /// Amount of ephemeral storage to allocate for the task. This parameter is used to expand the total amount of ephemeral storage available, beyond the default amount, for tasks hosted on AWS Fargate. See Ephemeral Storage.
  final pulumi.Input<pulumi_aws_ecs.TaskDefinitionEphemeralStorage?>?
  ephemeralStorage,

  /// The execution role that the Amazon ECS container agent and the Docker daemon can assume.
  /// Will be created automatically if not defined.
  final pulumi.Input<DefaultRoleWithPolicy?>? executionRole,

  /// An optional unique name for your task definition. If not specified, then a default will be created.
  final pulumi.Input<String?>? family,

  /// IPC resource namespace to be used for the containers in the task. Valid values: `host`, `task`, `none`.
  final pulumi.Input<String?>? ipcMode,

  /// A set of volume blocks that containers in your task may use.
  final pulumi.Input<DefaultLogGroup?>? logGroup,

  /// The amount (in MiB) of memory used by the task.  If not provided, a default will be computed
  /// based on the cumulative needs specified by [containerDefinitions]
  final pulumi.Input<String?>? memory,

  /// Docker networking mode to use for the containers in the task. Valid values: `awsvpc`, `bridge`, `host`, and `none`.
  final pulumi.Input<String?>? networkMode,

  /// Process namespace to use for the containers in the task. Valid values: host`, `task`.
  final pulumi.Input<String?>? pidMode,

  /// Configuration block for rules that are taken into consideration during task placement. Maximum number of `placementConstraints` is `10`. Detailed below.
  final pulumi.Input<List<pulumi_aws_ecs.TaskDefinitionPlacementConstraint>?>?
  placementConstraints,

  /// Configuration block for the App Mesh proxy. Detailed below.
  final pulumi.Input<pulumi_aws_ecs.TaskDefinitionProxyConfiguration?>?
  proxyConfiguration,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block for runtimePlatform that containers in your task may use.
  final pulumi.Input<pulumi_aws_ecs.TaskDefinitionRuntimePlatform?>?
  runtimePlatform,

  /// Whether to retain the old revision when the resource is destroyed or replacement is necessary. Default is `false`.
  final pulumi.Input<bool?>? skipDestroy,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// IAM role that allows your Amazon ECS container task to make calls to other AWS services.
  /// Will be created automatically if not defined.
  final pulumi.Input<DefaultRoleWithPolicy?>? taskRole,

  /// Whether should track latest `ACTIVE` task definition on AWS or the one created with the resource stored in state. Default is `false`. Useful in the event the task definition is modified outside of this resource.
  final pulumi.Input<bool?>? trackLatest,

  /// Repeatable configuration block for volumes that containers in your task may use. Detailed below.
  ///
  /// &gt; **NOTE:** Proper escaping is required for JSON field values containing quotes (`"`) such as `environment` values. If directly setting the JSON, they should be escaped as `\"` in the JSON,  e.g., `"value": "I \"love\" escaped quotes"`. If using a variable value, they should be escaped as `\\\"` in the variable, e.g., `value = "I \\\"love\\\" escaped quotes"` in the variable and `"value": "${var.myvariable}"` in the JSON.
  ///
  /// &gt; **Note:** Fault injection only works with tasks using the `awsvpc` or `host` network modes. Fault injection isn't available on Windows.
  final pulumi.Input<List<pulumi_aws_ecs.TaskDefinitionVolume>?>? volumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'container':
          ?pulumi.Input.mapOptionalInputValue<
            TaskDefinitionContainerDefinition,
            Map<String, dynamic>
          >(container, (value) => value.toMap()),
      'containers':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, TaskDefinitionContainerDefinition>,
            Map<String, Map<String, dynamic>>
          >(
            containers,
            (value) =>
                pulumi.Input.encodeMapValues<
                  TaskDefinitionContainerDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cpu': ?cpu,
      'enableFaultInjection': ?enableFaultInjection,
      'ephemeralStorage':
          ?pulumi.Input.mapOptionalInputValue<
            pulumi_aws_ecs.TaskDefinitionEphemeralStorage,
            Map<String, dynamic>
          >(ephemeralStorage, (value) => value.toMap()),
      'executionRole':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultRoleWithPolicy,
            Map<String, dynamic>
          >(executionRole, (value) => value.toMap()),
      'family': ?family,
      'ipcMode': ?ipcMode,
      'logGroup':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultLogGroup,
            Map<String, dynamic>
          >(logGroup, (value) => value.toMap()),
      'memory': ?memory,
      'networkMode': ?networkMode,
      'pidMode': ?pidMode,
      'placementConstraints':
          ?pulumi.Input.mapOptionalInputValue<
            List<pulumi_aws_ecs.TaskDefinitionPlacementConstraint>,
            List<Map<String, dynamic>>
          >(
            placementConstraints,
            (value) =>
                pulumi.Input.encodeList<
                  pulumi_aws_ecs.TaskDefinitionPlacementConstraint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'proxyConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            pulumi_aws_ecs.TaskDefinitionProxyConfiguration,
            Map<String, dynamic>
          >(proxyConfiguration, (value) => value.toMap()),
      'region': ?region,
      'runtimePlatform':
          ?pulumi.Input.mapOptionalInputValue<
            pulumi_aws_ecs.TaskDefinitionRuntimePlatform,
            Map<String, dynamic>
          >(runtimePlatform, (value) => value.toMap()),
      'skipDestroy': ?skipDestroy,
      'tags': ?tags,
      'taskRole':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultRoleWithPolicy,
            Map<String, dynamic>
          >(taskRole, (value) => value.toMap()),
      'trackLatest': ?trackLatest,
      'volumes':
          ?pulumi.Input.mapOptionalInputValue<
            List<pulumi_aws_ecs.TaskDefinitionVolume>,
            List<Map<String, dynamic>>
          >(
            volumes,
            (value) =>
                pulumi.Input.encodeList<
                  pulumi_aws_ecs.TaskDefinitionVolume,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      container: pulumi.decodeOptionalObjectInput(
        map['container'],
        TaskDefinitionContainerDefinition.fromMap,
      ),
      containers: pulumi.decodeOptionalInput(
        map['containers'],
        (value) => pulumi.decodeObjectMap(
          value,
          TaskDefinitionContainerDefinition.fromMap,
        ),
      ),
      cpu: pulumi.decodeOptionalInput(map['cpu'], pulumi.decodeString),
      enableFaultInjection: pulumi.decodeOptionalInput(
        map['enableFaultInjection'],
        pulumi.decodeBool,
      ),
      ephemeralStorage: pulumi.decodeOptionalObjectInput(
        map['ephemeralStorage'],
        pulumi_aws_ecs.TaskDefinitionEphemeralStorage.fromMap,
      ),
      executionRole: pulumi.decodeOptionalObjectInput(
        map['executionRole'],
        DefaultRoleWithPolicy.fromMap,
      ),
      family: pulumi.decodeOptionalInput(map['family'], pulumi.decodeString),
      ipcMode: pulumi.decodeOptionalInput(map['ipcMode'], pulumi.decodeString),
      logGroup: pulumi.decodeOptionalObjectInput(
        map['logGroup'],
        DefaultLogGroup.fromMap,
      ),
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
          pulumi_aws_ecs.TaskDefinitionPlacementConstraint.fromMap,
        ),
      ),
      proxyConfiguration: pulumi.decodeOptionalObjectInput(
        map['proxyConfiguration'],
        pulumi_aws_ecs.TaskDefinitionProxyConfiguration.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      runtimePlatform: pulumi.decodeOptionalObjectInput(
        map['runtimePlatform'],
        pulumi_aws_ecs.TaskDefinitionRuntimePlatform.fromMap,
      ),
      skipDestroy: pulumi.decodeOptionalInput(
        map['skipDestroy'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      taskRole: pulumi.decodeOptionalObjectInput(
        map['taskRole'],
        DefaultRoleWithPolicy.fromMap,
      ),
      trackLatest: pulumi.decodeOptionalInput(
        map['trackLatest'],
        pulumi.decodeBool,
      ),
      volumes: pulumi.decodeOptionalInput(
        map['volumes'],
        (value) => pulumi.decodeObjectList(
          value,
          pulumi_aws_ecs.TaskDefinitionVolume.fromMap,
        ),
      ),
    );
  }
}
