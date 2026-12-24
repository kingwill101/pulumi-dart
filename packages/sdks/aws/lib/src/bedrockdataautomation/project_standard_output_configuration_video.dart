// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_standard_output_configuration_video_extraction.dart';
import 'project_standard_output_configuration_video_generative_field.dart';

class const ProjectStandardOutputConfigurationVideo({
  /// Extraction settings. See `standard_output_configuration.video.extraction` Block below.
  final pulumi.Input<ProjectStandardOutputConfigurationVideoExtraction?>?
  extraction,

  /// Generative output settings. See `video.generative_field` Block below.
  final pulumi.Input<ProjectStandardOutputConfigurationVideoGenerativeField?>?
  generativeField,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extraction':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectStandardOutputConfigurationVideoExtraction,
            Map<String, dynamic>
          >(extraction, (value) => value.toMap()),
      'generativeField':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectStandardOutputConfigurationVideoGenerativeField,
            Map<String, dynamic>
          >(generativeField, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extraction: pulumi.decodeOptionalObjectInput(
        map['extraction'],
        ProjectStandardOutputConfigurationVideoExtraction.fromMap,
      ),
      generativeField: pulumi.decodeOptionalObjectInput(
        map['generativeField'],
        ProjectStandardOutputConfigurationVideoGenerativeField.fromMap,
      ),
    );
  }
}
