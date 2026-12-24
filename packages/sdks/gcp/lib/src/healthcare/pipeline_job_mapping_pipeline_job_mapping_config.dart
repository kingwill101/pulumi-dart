// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'pipeline_job_mapping_pipeline_job_mapping_config_whistle_config_source.dart';

class const PipelineJobMappingPipelineJobMappingConfig({
  /// Describes the mapping configuration.
  final pulumi.Input<String?>? description,

  /// Specifies the path to the mapping configuration for harmonization pipeline.
  /// Structure is documented below.
  final pulumi.Input<
    PipelineJobMappingPipelineJobMappingConfigWhistleConfigSource?
  >?
  whistleConfigSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'whistleConfigSource':
          ?pulumi.Input.mapOptionalInputValue<
            PipelineJobMappingPipelineJobMappingConfigWhistleConfigSource,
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
      whistleConfigSource: pulumi.decodeOptionalObjectInput(
        map['whistleConfigSource'],
        PipelineJobMappingPipelineJobMappingConfigWhistleConfigSource.fromMap,
      ),
    );
  }
}
