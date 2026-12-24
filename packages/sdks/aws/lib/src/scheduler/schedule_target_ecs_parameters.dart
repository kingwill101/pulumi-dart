// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schedule_target_ecs_parameters_capacity_provider_strategy.dart';
import 'schedule_target_ecs_parameters_network_configuration.dart';
import 'schedule_target_ecs_parameters_placement_constraint.dart';
import 'schedule_target_ecs_parameters_placement_strategy.dart';

class const ScheduleTargetEcsParameters({
  /// Up to `6` capacity provider strategies to use for the task. Detailed below.
  final pulumi.Input<
    List<ScheduleTargetEcsParametersCapacityProviderStrategy>?
  >?
  capacityProviderStrategies,

  /// Specifies whether to enable Amazon ECS managed tags for the task. For more information, see [Tagging Your Amazon ECS Resources](https://docs.aws.amazon.com/AmazonECS/latest/developerguide/ecs-using-tags.html) in the Amazon ECS Developer Guide.
  final pulumi.Input<bool?>? enableEcsManagedTags,

  /// Specifies whether to enable the execute command functionality for the containers in this task.
  final pulumi.Input<bool?>? enableExecuteCommand,

  /// Specifies an ECS task group for the task. At most 255 characters.
  final pulumi.Input<String?>? group,

  /// Specifies the launch type on which your task is running. The launch type that you specify here must match one of the launch type (compatibilities) of the target task. One of: `EC2`, `FARGATE`, `EXTERNAL`.
  final pulumi.Input<String?>? launchType,

  /// Configures the networking associated with the task. Detailed below.
  final pulumi.Input<ScheduleTargetEcsParametersNetworkConfiguration?>?
  networkConfiguration,

  /// A set of up to 10 placement constraints to use for the task. Detailed below.
  final pulumi.Input<List<ScheduleTargetEcsParametersPlacementConstraint>?>?
  placementConstraints,

  /// A set of up to 5 placement strategies. Detailed below.
  final pulumi.Input<List<ScheduleTargetEcsParametersPlacementStrategy>?>?
  placementStrategies,

  /// Specifies the platform version for the task. Specify only the numeric portion of the platform version, such as `1.1.0`.
  final pulumi.Input<String?>? platformVersion,

  /// Specifies whether to propagate the tags from the task definition to the task. One of: `TASK_DEFINITION`.
  final pulumi.Input<String?>? propagateTags,

  /// Reference ID to use for the task.
  final pulumi.Input<String?>? referenceId,

  /// The metadata that you apply to the task. Each tag consists of a key and an optional value. For more information, see [`RunTask`](https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_RunTask.html) in the Amazon ECS API Reference.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The number of tasks to create. Ranges from `1` (default) to `10`.
  final pulumi.Input<int?>? taskCount,

  /// ARN of the task definition to use.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> taskDefinitionArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityProviderStrategies':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScheduleTargetEcsParametersCapacityProviderStrategy>,
            List<Map<String, dynamic>>
          >(
            capacityProviderStrategies,
            (value) =>
                pulumi.Input.encodeList<
                  ScheduleTargetEcsParametersCapacityProviderStrategy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableEcsManagedTags': ?enableEcsManagedTags,
      'enableExecuteCommand': ?enableExecuteCommand,
      'group': ?group,
      'launchType': ?launchType,
      'networkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            ScheduleTargetEcsParametersNetworkConfiguration,
            Map<String, dynamic>
          >(networkConfiguration, (value) => value.toMap()),
      'placementConstraints':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScheduleTargetEcsParametersPlacementConstraint>,
            List<Map<String, dynamic>>
          >(
            placementConstraints,
            (value) =>
                pulumi.Input.encodeList<
                  ScheduleTargetEcsParametersPlacementConstraint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'placementStrategies':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScheduleTargetEcsParametersPlacementStrategy>,
            List<Map<String, dynamic>>
          >(
            placementStrategies,
            (value) =>
                pulumi.Input.encodeList<
                  ScheduleTargetEcsParametersPlacementStrategy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'platformVersion': ?platformVersion,
      'propagateTags': ?propagateTags,
      'referenceId': ?referenceId,
      'tags': ?tags,
      'taskCount': ?taskCount,
      'taskDefinitionArn': taskDefinitionArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacityProviderStrategies: pulumi.decodeOptionalInput(
        map['capacityProviderStrategies'],
        (value) => pulumi.decodeObjectList(
          value,
          ScheduleTargetEcsParametersCapacityProviderStrategy.fromMap,
        ),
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
        ScheduleTargetEcsParametersNetworkConfiguration.fromMap,
      ),
      placementConstraints: pulumi.decodeOptionalInput(
        map['placementConstraints'],
        (value) => pulumi.decodeObjectList(
          value,
          ScheduleTargetEcsParametersPlacementConstraint.fromMap,
        ),
      ),
      placementStrategies: pulumi.decodeOptionalInput(
        map['placementStrategies'],
        (value) => pulumi.decodeObjectList(
          value,
          ScheduleTargetEcsParametersPlacementStrategy.fromMap,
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
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      taskCount: pulumi.decodeOptionalInput(map['taskCount'], pulumi.decodeInt),
      taskDefinitionArn: pulumi.decodeInput(
        map['taskDefinitionArn'],
        pulumi.decodeString,
      ),
    );
  }
}
