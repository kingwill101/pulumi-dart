// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delivery_pipeline_serial_pipeline_stage_strategy_canary_canary_deployment_analysis_custom_check_task.dart';

class const DeliveryPipelineSerialPipelineStageStrategyCanaryCanaryDeploymentAnalysisCustomCheck({
  /// Optional. The frequency at which the custom check will be run, with a minimum and default of 5 minutes.
  final pulumi.Input<String?>? frequency,

  /// Required. The ID of the custom Analysis check.
  required final pulumi.Input<String> id,

  /// Required. The Task to be run for this custom check.
  final pulumi.Input<
    DeliveryPipelineSerialPipelineStageStrategyCanaryCanaryDeploymentAnalysisCustomCheckTask?
  >?
  task,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frequency': ?frequency,
      'id': id,
      'task':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryPipelineSerialPipelineStageStrategyCanaryCanaryDeploymentAnalysisCustomCheckTask,
            Map<String, dynamic>
          >(task, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frequency: pulumi.decodeOptionalInput(
        map['frequency'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      task: pulumi.decodeOptionalObjectInput(
        map['task'],
        DeliveryPipelineSerialPipelineStageStrategyCanaryCanaryDeploymentAnalysisCustomCheckTask
            .fromMap,
      ),
    );
  }
}
