// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipe_target_parameters_ecs_task_parameters_capacity_provider_strategy.dart';
import 'pipe_target_parameters_ecs_task_parameters_network_configuration.dart';
import 'pipe_target_parameters_ecs_task_parameters_overrides.dart';
import 'pipe_target_parameters_ecs_task_parameters_placement_constraint.dart';
import 'pipe_target_parameters_ecs_task_parameters_placement_strategy.dart';

class const PipeTargetParametersEcsTaskParameters({
  /// List of capacity provider strategies to use for the task. If a capacityProviderStrategy is specified, the launchType parameter must be omitted. If no capacityProviderStrategy or launchType is specified, the defaultCapacityProviderStrategy for the cluster is used. See `capacityProviderStrategy` Block for details.
  final pulumi.Input<
    List<PipeTargetParametersEcsTaskParametersCapacityProviderStrategy>?
  >?
  capacityProviderStrategies,

  /// Whether to enable Amazon ECS managed tags for the task. Valid values: true, false.
  final pulumi.Input<bool?>? enableEcsManagedTags,

  /// Whether to enable the execute command functionality for the containers in this task. If true, this enables execute command functionality on all containers in the task. Valid values: true, false.
  final pulumi.Input<bool?>? enableExecuteCommand,

  /// Amazon ECS task group for the task. The maximum length is 255 characters.
  final pulumi.Input<String?>? group,

  /// Launch type on which your task is running. The launch type that you specify here must match one of the launch type (compatibilities) of the target task. The FARGATE value is supported only in the Regions where AWS Fargate with Amazon ECS is supported. Valid Values: EC2, FARGATE, EXTERNAL
  final pulumi.Input<String?>? launchType,

  /// Use this structure if the Amazon ECS task uses the awsvpc network mode. This structure specifies the VPC subnets and security groups associated with the task, and whether a public IP address is to be used. This structure is required if LaunchType is FARGATE because the awsvpc mode is required for Fargate tasks. If you specify NetworkConfiguration when the target ECS task does not use the awsvpc network mode, the task fails. See `networkConfiguration` Block for details.
  final pulumi.Input<
    PipeTargetParametersEcsTaskParametersNetworkConfiguration?
  >?
  networkConfiguration,

  /// Overrides that are associated with a task. See `overrides` Block for details.
  final pulumi.Input<PipeTargetParametersEcsTaskParametersOverrides?>?
  overrides,

  /// Array of placement constraint objects to use for the task. You can specify up to 10 constraints per task (including constraints in the task definition and those specified at runtime). See `placementConstraint` Block for details.
  final pulumi.Input<
    List<PipeTargetParametersEcsTaskParametersPlacementConstraint>?
  >?
  placementConstraints,

  /// Placement strategy objects to use for the task. You can specify a maximum of five strategy rules per task. See `placementStrategy` Block for details.
  final pulumi.Input<
    List<PipeTargetParametersEcsTaskParametersPlacementStrategy>?
  >?
  placementStrategies,

  /// Platform version for the task. Specify only the numeric portion of the platform version, such as 1.1.0. This structure is used only if LaunchType is FARGATE.
  final pulumi.Input<String?>? platformVersion,

  /// Whether to propagate the tags from the task definition to the task. If no value is specified, the tags are not propagated. Tags can only be propagated to the task during task creation. To add tags to a task after task creation, use the TagResource API action. Valid Values: TASK_DEFINITION
  final pulumi.Input<String?>? propagateTags,

  /// Reference ID to use for the task. Maximum length of 1,024.
  final pulumi.Input<String?>? referenceId,

  /// Key-value map of tags that you apply to the task to help you categorize and organize them.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Number of tasks to create based on TaskDefinition. The default is 1.
  final pulumi.Input<int?>? taskCount,

  /// ARN of the task definition to use if the event target is an Amazon ECS task.
  required final pulumi.Input<String> taskDefinitionArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacityProviderStrategies':
          ?pulumi.Input.mapOptionalInputValue<
            List<PipeTargetParametersEcsTaskParametersCapacityProviderStrategy>,
            List<Map<String, dynamic>>
          >(
            capacityProviderStrategies,
            (value) =>
                pulumi.Input.encodeList<
                  PipeTargetParametersEcsTaskParametersCapacityProviderStrategy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableEcsManagedTags': ?enableEcsManagedTags,
      'enableExecuteCommand': ?enableExecuteCommand,
      'group': ?group,
      'launchType': ?launchType,
      'networkConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            PipeTargetParametersEcsTaskParametersNetworkConfiguration,
            Map<String, dynamic>
          >(networkConfiguration, (value) => value.toMap()),
      'overrides':
          ?pulumi.Input.mapOptionalInputValue<
            PipeTargetParametersEcsTaskParametersOverrides,
            Map<String, dynamic>
          >(overrides, (value) => value.toMap()),
      'placementConstraints':
          ?pulumi.Input.mapOptionalInputValue<
            List<PipeTargetParametersEcsTaskParametersPlacementConstraint>,
            List<Map<String, dynamic>>
          >(
            placementConstraints,
            (value) =>
                pulumi.Input.encodeList<
                  PipeTargetParametersEcsTaskParametersPlacementConstraint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'placementStrategies':
          ?pulumi.Input.mapOptionalInputValue<
            List<PipeTargetParametersEcsTaskParametersPlacementStrategy>,
            List<Map<String, dynamic>>
          >(
            placementStrategies,
            (value) =>
                pulumi.Input.encodeList<
                  PipeTargetParametersEcsTaskParametersPlacementStrategy,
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
          PipeTargetParametersEcsTaskParametersCapacityProviderStrategy.fromMap,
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
        PipeTargetParametersEcsTaskParametersNetworkConfiguration.fromMap,
      ),
      overrides: pulumi.decodeOptionalObjectInput(
        map['overrides'],
        PipeTargetParametersEcsTaskParametersOverrides.fromMap,
      ),
      placementConstraints: pulumi.decodeOptionalInput(
        map['placementConstraints'],
        (value) => pulumi.decodeObjectList(
          value,
          PipeTargetParametersEcsTaskParametersPlacementConstraint.fromMap,
        ),
      ),
      placementStrategies: pulumi.decodeOptionalInput(
        map['placementStrategies'],
        (value) => pulumi.decodeObjectList(
          value,
          PipeTargetParametersEcsTaskParametersPlacementStrategy.fromMap,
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
