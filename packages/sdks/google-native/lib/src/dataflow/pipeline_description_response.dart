// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'display_data_response.dart';
import 'execution_stage_summary_response.dart';
import 'transform_summary_response.dart';

/// A descriptive representation of submitted pipeline as well as the executed form. This data is provided by the Dataflow service for ease of visualizing the pipeline and interpreting Dataflow provided metrics.
class const PipelineDescriptionResponse({
  /// Pipeline level display data.
  required final pulumi.Input<List<DisplayDataResponse>> displayData,

  /// Description of each stage of execution of the pipeline.
  required final pulumi.Input<List<ExecutionStageSummaryResponse>>
  executionPipelineStage,

  /// Description of each transform in the pipeline and collections between them.
  required final pulumi.Input<List<TransformSummaryResponse>>
  originalPipelineTransform,

  /// A hash value of the submitted pipeline portable graph step names if exists.
  required final pulumi.Input<String> stepNamesHash,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayData':
          pulumi.Input.mapInputValue<
            List<DisplayDataResponse>,
            List<Map<String, dynamic>>
          >(
            displayData,
            (value) =>
                pulumi.Input.encodeList<
                  DisplayDataResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'executionPipelineStage':
          pulumi.Input.mapInputValue<
            List<ExecutionStageSummaryResponse>,
            List<Map<String, dynamic>>
          >(
            executionPipelineStage,
            (value) =>
                pulumi.Input.encodeList<
                  ExecutionStageSummaryResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'originalPipelineTransform':
          pulumi.Input.mapInputValue<
            List<TransformSummaryResponse>,
            List<Map<String, dynamic>>
          >(
            originalPipelineTransform,
            (value) =>
                pulumi.Input.encodeList<
                  TransformSummaryResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'stepNamesHash': stepNamesHash,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayData: pulumi.decodeInput(
        map['displayData'],
        (value) => pulumi.decodeObjectList(value, DisplayDataResponse.fromMap),
      ),
      executionPipelineStage: pulumi.decodeInput(
        map['executionPipelineStage'],
        (value) => pulumi.decodeObjectList(
          value,
          ExecutionStageSummaryResponse.fromMap,
        ),
      ),
      originalPipelineTransform: pulumi.decodeInput(
        map['originalPipelineTransform'],
        (value) =>
            pulumi.decodeObjectList(value, TransformSummaryResponse.fromMap),
      ),
      stepNamesHash: pulumi.decodeInput(
        map['stepNamesHash'],
        pulumi.decodeString,
      ),
    );
  }
}
