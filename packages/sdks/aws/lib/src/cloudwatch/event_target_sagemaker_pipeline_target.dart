// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'event_target_sagemaker_pipeline_target_pipeline_parameter_list.dart';

class const EventTargetSagemakerPipelineTarget({
  /// List of Parameter names and values for SageMaker AI Model Building Pipeline execution.
  final pulumi.Input<
    List<EventTargetSagemakerPipelineTargetPipelineParameterList>?
  >?
  pipelineParameterLists,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pipelineParameterLists':
          ?pulumi.Input.mapOptionalInputValue<
            List<EventTargetSagemakerPipelineTargetPipelineParameterList>,
            List<Map<String, dynamic>>
          >(
            pipelineParameterLists,
            (value) =>
                pulumi.Input.encodeList<
                  EventTargetSagemakerPipelineTargetPipelineParameterList,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pipelineParameterLists: pulumi.decodeOptionalInput(
        map['pipelineParameterLists'],
        (value) => pulumi.decodeObjectList(
          value,
          EventTargetSagemakerPipelineTargetPipelineParameterList.fromMap,
        ),
      ),
    );
  }
}
