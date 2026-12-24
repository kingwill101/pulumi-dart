// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_pipeline_job_job_detail_pipeline_context.dart';
import 'ai_pipeline_job_job_detail_pipeline_run_context.dart';
import 'ai_pipeline_job_job_detail_task_detail.dart';

class const AiPipelineJobJobDetail({
  /// (Output)
  /// The context of the pipeline.
  /// Structure is documented below.
  final pulumi.Input<List<AiPipelineJobJobDetailPipelineContext>?>?
  pipelineContexts,

  /// (Output)
  /// The context of the current pipeline run.
  /// Structure is documented below.
  final pulumi.Input<List<AiPipelineJobJobDetailPipelineRunContext>?>?
  pipelineRunContexts,

  /// (Output)
  /// The runtime details of the tasks under the pipeline.
  /// Structure is documented below.
  final pulumi.Input<List<AiPipelineJobJobDetailTaskDetail>?>? taskDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pipelineContexts':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiPipelineJobJobDetailPipelineContext>,
            List<Map<String, dynamic>>
          >(
            pipelineContexts,
            (value) =>
                pulumi.Input.encodeList<
                  AiPipelineJobJobDetailPipelineContext,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pipelineRunContexts':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiPipelineJobJobDetailPipelineRunContext>,
            List<Map<String, dynamic>>
          >(
            pipelineRunContexts,
            (value) =>
                pulumi.Input.encodeList<
                  AiPipelineJobJobDetailPipelineRunContext,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'taskDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiPipelineJobJobDetailTaskDetail>,
            List<Map<String, dynamic>>
          >(
            taskDetails,
            (value) =>
                pulumi.Input.encodeList<
                  AiPipelineJobJobDetailTaskDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pipelineContexts: pulumi.decodeOptionalInput(
        map['pipelineContexts'],
        (value) => pulumi.decodeObjectList(
          value,
          AiPipelineJobJobDetailPipelineContext.fromMap,
        ),
      ),
      pipelineRunContexts: pulumi.decodeOptionalInput(
        map['pipelineRunContexts'],
        (value) => pulumi.decodeObjectList(
          value,
          AiPipelineJobJobDetailPipelineRunContext.fromMap,
        ),
      ),
      taskDetails: pulumi.decodeOptionalInput(
        map['taskDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          AiPipelineJobJobDetailTaskDetail.fromMap,
        ),
      ),
    );
  }
}
