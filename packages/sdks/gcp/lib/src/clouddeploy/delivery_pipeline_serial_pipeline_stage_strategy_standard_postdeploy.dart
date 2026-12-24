// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'delivery_pipeline_serial_pipeline_stage_strategy_standard_postdeploy_task.dart';

class const DeliveryPipelineSerialPipelineStageStrategyStandardPostdeploy({
  /// Optional. A sequence of skaffold custom actions to invoke during execution of the postdeploy job.
  final pulumi.Input<List<String>?>? actions,

  /// Optional. The tasks that will run as a part of the postdeploy job. Only one of `actions` or `tasks` can be specified.
  final pulumi.Input<
    List<DeliveryPipelineSerialPipelineStageStrategyStandardPostdeployTask>?
  >?
  tasks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': ?actions,
      'tasks':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              DeliveryPipelineSerialPipelineStageStrategyStandardPostdeployTask
            >,
            List<Map<String, dynamic>>
          >(
            tasks,
            (value) =>
                pulumi.Input.encodeList<
                  DeliveryPipelineSerialPipelineStageStrategyStandardPostdeployTask,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tasks: pulumi.decodeOptionalInput(
        map['tasks'],
        (value) => pulumi.decodeObjectList(
          value,
          DeliveryPipelineSerialPipelineStageStrategyStandardPostdeployTask
              .fromMap,
        ),
      ),
    );
  }
}
