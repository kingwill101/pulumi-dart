// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_standard_output_configuration_image_extraction.dart';
import 'project_standard_output_configuration_image_generative_field.dart';

class const ProjectStandardOutputConfigurationImage({
  /// Extraction settings. See `standard_output_configuration.video.extraction` Block below.
  final pulumi.Input<ProjectStandardOutputConfigurationImageExtraction?>?
  extraction,

  /// Generative output settings. See `video.generative_field` Block below.
  final pulumi.Input<ProjectStandardOutputConfigurationImageGenerativeField?>?
  generativeField,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extraction':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectStandardOutputConfigurationImageExtraction,
            Map<String, dynamic>
          >(extraction, (value) => value.toMap()),
      'generativeField':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectStandardOutputConfigurationImageGenerativeField,
            Map<String, dynamic>
          >(generativeField, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extraction: pulumi.decodeOptionalObjectInput(
        map['extraction'],
        ProjectStandardOutputConfigurationImageExtraction.fromMap,
      ),
      generativeField: pulumi.decodeOptionalObjectInput(
        map['generativeField'],
        ProjectStandardOutputConfigurationImageGenerativeField.fromMap,
      ),
    );
  }
}
