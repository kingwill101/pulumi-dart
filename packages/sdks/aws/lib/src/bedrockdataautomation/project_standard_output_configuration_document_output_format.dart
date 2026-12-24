// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_standard_output_configuration_document_output_format_additional_file_format.dart';
import 'project_standard_output_configuration_document_output_format_text_format.dart';

class const ProjectStandardOutputConfigurationDocumentOutputFormat({
  /// Whether to produce additional output files. See `additionalFileFormat` Block below.
  required final pulumi.Input<
    ProjectStandardOutputConfigurationDocumentOutputFormatAdditionalFileFormat
  >
  additionalFileFormat,

  /// Text output formats. See `textFormat` Block below.
  required final pulumi.Input<
    ProjectStandardOutputConfigurationDocumentOutputFormatTextFormat
  >
  textFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalFileFormat':
          pulumi.Input.mapInputValue<
            ProjectStandardOutputConfigurationDocumentOutputFormatAdditionalFileFormat,
            Map<String, dynamic>
          >(additionalFileFormat, (value) => value.toMap()),
      'textFormat':
          pulumi.Input.mapInputValue<
            ProjectStandardOutputConfigurationDocumentOutputFormatTextFormat,
            Map<String, dynamic>
          >(textFormat, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalFileFormat: pulumi.decodeObjectInput(
        map['additionalFileFormat'],
        ProjectStandardOutputConfigurationDocumentOutputFormatAdditionalFileFormat
            .fromMap,
      ),
      textFormat: pulumi.decodeObjectInput(
        map['textFormat'],
        ProjectStandardOutputConfigurationDocumentOutputFormatTextFormat
            .fromMap,
      ),
    );
  }
}
