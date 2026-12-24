// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'export_pipeline_target_properties_response.dart';
import 'import_pipeline_source_properties_response.dart';
import 'pipeline_trigger_descriptor_response.dart';
import 'progress_properties_response.dart';

/// The response properties returned for a pipeline run.
class const PipelineRunResponseResponse({
  /// The digest of the tar used to transfer the artifacts.
  final pulumi.Input<String?>? catalogDigest,

  /// The time the pipeline run finished.
  final pulumi.Input<String?>? finishTime,

  /// The artifacts imported in the pipeline run.
  final pulumi.Input<List<String>?>? importedArtifacts,

  /// The detailed error message for the pipeline run in the case of failure.
  final pulumi.Input<String?>? pipelineRunErrorMessage,

  /// The current progress of the copy operation.
  final pulumi.Input<ProgressPropertiesResponse?>? progress,

  /// The source of the pipeline run.
  final pulumi.Input<ImportPipelineSourcePropertiesResponse?>? source,

  /// The time the pipeline run started.
  final pulumi.Input<String?>? startTime,

  /// The current status of the pipeline run.
  final pulumi.Input<String?>? status,

  /// The target of the pipeline run.
  final pulumi.Input<ExportPipelineTargetPropertiesResponse?>? target,

  /// The trigger that caused the pipeline run.
  final pulumi.Input<PipelineTriggerDescriptorResponse?>? trigger,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catalogDigest': ?catalogDigest,
      'finishTime': ?finishTime,
      'importedArtifacts': ?importedArtifacts,
      'pipelineRunErrorMessage': ?pipelineRunErrorMessage,
      'progress':
          ?pulumi.Input.mapOptionalInputValue<
            ProgressPropertiesResponse,
            Map<String, dynamic>
          >(progress, (value) => value.toMap()),
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            ImportPipelineSourcePropertiesResponse,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'startTime': ?startTime,
      'status': ?status,
      'target':
          ?pulumi.Input.mapOptionalInputValue<
            ExportPipelineTargetPropertiesResponse,
            Map<String, dynamic>
          >(target, (value) => value.toMap()),
      'trigger':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineTriggerDescriptorResponse,
            Map<String, dynamic>
          >(trigger, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catalogDigest: pulumi.decodeOptionalInput(
        map['catalogDigest'],
        pulumi.decodeString,
      ),
      finishTime: pulumi.decodeOptionalInput(
        map['finishTime'],
        pulumi.decodeString,
      ),
      importedArtifacts: pulumi.decodeOptionalInput(
        map['importedArtifacts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      pipelineRunErrorMessage: pulumi.decodeOptionalInput(
        map['pipelineRunErrorMessage'],
        pulumi.decodeString,
      ),
      progress: pulumi.decodeOptionalObjectInput(
        map['progress'],
        ProgressPropertiesResponse.fromMap,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        ImportPipelineSourcePropertiesResponse.fromMap,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      target: pulumi.decodeOptionalObjectInput(
        map['target'],
        ExportPipelineTargetPropertiesResponse.fromMap,
      ),
      trigger: pulumi.decodeOptionalObjectInput(
        map['trigger'],
        PipelineTriggerDescriptorResponse.fromMap,
      ),
    );
  }
}
