// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delivery_pipeline_serial_pipeline_stage_strategy_standard_analysis_custom_check_task_container.dart';

class const DeliveryPipelineSerialPipelineStageStrategyStandardAnalysisCustomCheckTask({
  /// Optional. This task is represented by a container that is executed in the Cloud Build execution environment.
  final pulumi.Input<
    DeliveryPipelineSerialPipelineStageStrategyStandardAnalysisCustomCheckTaskContainer?
  >?
  container,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'container':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryPipelineSerialPipelineStageStrategyStandardAnalysisCustomCheckTaskContainer,
            Map<String, dynamic>
          >(container, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      container: pulumi.decodeOptionalObjectInput(
        map['container'],
        DeliveryPipelineSerialPipelineStageStrategyStandardAnalysisCustomCheckTaskContainer
            .fromMap,
      ),
    );
  }
}
