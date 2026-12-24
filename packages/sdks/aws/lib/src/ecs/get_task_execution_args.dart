// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_task_execution_capacity_provider_strategy.dart';
import 'get_task_execution_network_configuration.dart';
import 'get_task_execution_overrides.dart';
import 'get_task_execution_placement_constraint.dart';
import 'get_task_execution_placement_strategy.dart';

/// {@template pulumi_ecs_get_task_execution_get_task_execution_args_doc}
/// Arguments for getTaskExecution.
/// {@endtemplate}
/// {@macro pulumi_ecs_get_task_execution_get_task_execution_args_doc}
class const GetTaskExecutionArgs({
  /// Set of capacity provider strategies to use for the cluster. See below.
  final pulumi.Input<List<GetTaskExecutionCapacityProviderStrategy>?>?
  capacityProviderStrategies,

  /// Identifier that you provide to ensure the idempotency of the request. It must be unique and is case sensitive. Up to 64 characters are allowed. The valid characters are characters in the range of 33-126, inclusive. For more information, see [Ensuring idempotency](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/ECS_Idempotency.html).
  final pulumi.Input<String?>? clientToken,

  /// Short name or full ARN of the cluster to run the task on.
  required final pulumi.Input<String> cluster,

  /// Number of instantiations of the specified task to place on your cluster. You can specify up to 10 tasks for each call.
  final pulumi.Input<int?>? desiredCount,

  /// Whether to enable Amazon ECS managed tags for the tasks within the service.
  final pulumi.Input<bool?>? enableEcsManagedTags,

  /// Whether to enable Amazon ECS Exec for the tasks within the service.
  final pulumi.Input<bool?>? enableExecuteCommand,

  /// Name of the task group to associate with the task. The default value is the family name of the task definition.
  final pulumi.Input<String?>? group,

  /// Launch type on which to run your service. Valid values are `EC2`, `FARGATE`, and `EXTERNAL`.
  final pulumi.Input<String?>? launchType,

  /// Network configuration for the service. This parameter is required for task definitions that use the `awsvpc` network mode to receive their own Elastic Network Interface, and it is not supported for other network modes. See below.
  final pulumi.Input<GetTaskExecutionNetworkConfiguration?>?
  networkConfiguration,

  /// List of container overrides that specify the name of a container in the specified task definition and the overrides it should receive.
  final pulumi.Input<GetTaskExecutionOverrides?>? overrides,

  /// Array of placement constraint objects to use for the task. You can specify up to 10 constraints for each task. See below.
  final pulumi.Input<List<GetTaskExecutionPlacementConstraint>?>?
  placementConstraints,

  /// Placement strategy objects to use for the task. You can specify a maximum of 5 strategy rules for each task. See below.
  final pulumi.Input<List<GetTaskExecutionPlacementStrategy>?>?
  placementStrategies,

  /// Platform version the task uses. A platform version is only specified for tasks hosted on Fargate. If one isn't specified, the `LATEST` platform version is used.
  final pulumi.Input<String?>? platformVersion,

  /// Whether to propagate the tags from the task definition to the task. If no value is specified, the tags aren't propagated. An error will be received if you specify the `SERVICE` option when running a task. Valid values are `TASK_DEFINITION` or `NONE`.
  final pulumi.Input<String?>? propagateTags,

  /// Reference ID to use for the task.
  final pulumi.Input<String?>? referenceId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Optional tag specified when a task is started.
  final pulumi.Input<String?>? startedBy,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Family and revision (`family:revision`) or full ARN of the task definition to run. If a revision isn't specified, the latest `ACTIVE` revision is used.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> taskDefinition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityProviderStrategies':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetTaskExecutionCapacityProviderStrategy>,
            List<Map<String, dynamic>>
          >(
            capacityProviderStrategies,
            (value) =>
                pulumi.Input.encodeList<
                  GetTaskExecutionCapacityProviderStrategy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'clientToken': ?clientToken,
      'cluster': cluster,
      'desiredCount': ?desiredCount,
      'enableEcsManagedTags': ?enableEcsManagedTags,
      'enableExecuteCommand': ?enableExecuteCommand,
      'group': ?group,
      'launchType': ?launchType,
      'networkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            GetTaskExecutionNetworkConfiguration,
            Map<String, dynamic>
          >(networkConfiguration, (value) => value.toMap()),
      'overrides':
          ?pulumi.Input.mapOptionalInputValue<
            GetTaskExecutionOverrides,
            Map<String, dynamic>
          >(overrides, (value) => value.toMap()),
      'placementConstraints':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetTaskExecutionPlacementConstraint>,
            List<Map<String, dynamic>>
          >(
            placementConstraints,
            (value) =>
                pulumi.Input.encodeList<
                  GetTaskExecutionPlacementConstraint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'placementStrategies':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetTaskExecutionPlacementStrategy>,
            List<Map<String, dynamic>>
          >(
            placementStrategies,
            (value) =>
                pulumi.Input.encodeList<
                  GetTaskExecutionPlacementStrategy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'platformVersion': ?platformVersion,
      'propagateTags': ?propagateTags,
      'referenceId': ?referenceId,
      'region': ?region,
      'startedBy': ?startedBy,
      'tags': ?tags,
      'taskDefinition': taskDefinition,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityProviderStrategies: pulumi.decodeOptionalInput(
        map['capacityProviderStrategies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTaskExecutionCapacityProviderStrategy.fromMap,
        ),
      ),
      clientToken: pulumi.decodeOptionalInput(
        map['clientToken'],
        pulumi.decodeString,
      ),
      cluster: pulumi.decodeInput(map['cluster'], pulumi.decodeString),
      desiredCount: pulumi.decodeOptionalInput(
        map['desiredCount'],
        pulumi.decodeInt,
      ),
      enableEcsManagedTags: pulumi.decodeOptionalInput(
        map['enableEcsManagedTags'],
        pulumi.decodeBool,
      ),
      enableExecuteCommand: pulumi.decodeOptionalInput(
        map['enableExecuteCommand'],
        pulumi.decodeBool,
      ),
      group: pulumi.decodeOptionalInput(map['group'], pulumi.decodeString),
      launchType: pulumi.decodeOptionalInput(
        map['launchType'],
        pulumi.decodeString,
      ),
      networkConfiguration: pulumi.decodeOptionalObjectInput(
        map['networkConfiguration'],
        GetTaskExecutionNetworkConfiguration.fromMap,
      ),
      overrides: pulumi.decodeOptionalObjectInput(
        map['overrides'],
        GetTaskExecutionOverrides.fromMap,
      ),
      placementConstraints: pulumi.decodeOptionalInput(
        map['placementConstraints'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTaskExecutionPlacementConstraint.fromMap,
        ),
      ),
      placementStrategies: pulumi.decodeOptionalInput(
        map['placementStrategies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetTaskExecutionPlacementStrategy.fromMap,
        ),
      ),
      platformVersion: pulumi.decodeOptionalInput(
        map['platformVersion'],
        pulumi.decodeString,
      ),
      propagateTags: pulumi.decodeOptionalInput(
        map['propagateTags'],
        pulumi.decodeString,
      ),
      referenceId: pulumi.decodeOptionalInput(
        map['referenceId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      startedBy: pulumi.decodeOptionalInput(
        map['startedBy'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      taskDefinition: pulumi.decodeInput(
        map['taskDefinition'],
        pulumi.decodeString,
      ),
    );
  }
}
