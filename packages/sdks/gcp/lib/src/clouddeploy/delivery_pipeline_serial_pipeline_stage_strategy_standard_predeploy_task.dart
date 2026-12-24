// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delivery_pipeline_serial_pipeline_stage_strategy_standard_predeploy_task_container.dart';

class const DeliveryPipelineSerialPipelineStageStrategyStandardPredeployTask({
  /// Optional. This task is represented by a container that is executed in the Cloud Build execution environment.
  final pulumi.Input<
    DeliveryPipelineSerialPipelineStageStrategyStandardPredeployTaskContainer?
  >?
  container,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'container':
          ?pulumi.Input.mapOptionalInputValue<
            DeliveryPipelineSerialPipelineStageStrategyStandardPredeployTaskContainer,
            Map<String, dynamic>
          >(container, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      container: pulumi.decodeOptionalObjectInput(
        map['container'],
        DeliveryPipelineSerialPipelineStageStrategyStandardPredeployTaskContainer
            .fromMap,
      ),
    );
  }
}
