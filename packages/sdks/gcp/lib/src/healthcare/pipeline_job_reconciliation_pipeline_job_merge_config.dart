// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_job_reconciliation_pipeline_job_merge_config_whistle_config_source.dart';

class const PipelineJobReconciliationPipelineJobMergeConfig({
  /// Describes the mapping configuration.
  final pulumi.Input<String?>? description,

  /// Specifies the path to the mapping configuration for harmonization pipeline.
  /// Structure is documented below.
  required final pulumi.Input<
    PipelineJobReconciliationPipelineJobMergeConfigWhistleConfigSource
  >
  whistleConfigSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'whistleConfigSource':
          pulumi.Input.mapInputValue<
            PipelineJobReconciliationPipelineJobMergeConfigWhistleConfigSource,
            Map<String, dynamic>
          >(whistleConfigSource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      whistleConfigSource: pulumi.decodeObjectInput(
        map['whistleConfigSource'],
        PipelineJobReconciliationPipelineJobMergeConfigWhistleConfigSource
            .fromMap,
      ),
    );
  }
}
