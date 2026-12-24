// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delivery_pipeline_serial_pipeline_stage_strategy_standard_verify_config_task.dart';

class const DeliveryPipelineSerialPipelineStageStrategyStandardVerifyConfig({
  /// Optional. The tasks that will run as a part of the verify job. The tasks are executed sequentially in the order specified.
  final pulumi.Input<
    List<DeliveryPipelineSerialPipelineStageStrategyStandardVerifyConfigTask>?
  >?
  tasks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tasks':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DeliveryPipelineSerialPipelineStageStrategyStandardVerifyConfigTask
            >,
            List<Map<String, dynamic>>
          >(
            tasks,
            (value) =>
                pulumi.Input.encodeList<
                  DeliveryPipelineSerialPipelineStageStrategyStandardVerifyConfigTask,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tasks: pulumi.decodeOptionalInput(
        map['tasks'],
        (value) => pulumi.decodeObjectList(
          value,
          DeliveryPipelineSerialPipelineStageStrategyStandardVerifyConfigTask
              .fromMap,
        ),
      ),
    );
  }
}
