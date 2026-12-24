// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_standard_output_configuration_document_extraction.dart';
import 'project_standard_output_configuration_document_generative_field.dart';
import 'project_standard_output_configuration_document_output_format.dart';

class const ProjectStandardOutputConfigurationDocument({
  /// Extraction settings. See `standard_output_configuration.video.extraction` Block below.
  final pulumi.Input<ProjectStandardOutputConfigurationDocumentExtraction?>?
  extraction,

  /// Generative output settings. See `video.generative_field` Block below.
  final pulumi.Input<
    ProjectStandardOutputConfigurationDocumentGenerativeField?
  >?
  generativeField,

  /// Output format settings. See `outputFormat` Block below.
  final pulumi.Input<ProjectStandardOutputConfigurationDocumentOutputFormat?>?
  outputFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extraction':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectStandardOutputConfigurationDocumentExtraction,
            Map<String, dynamic>
          >(extraction, (value) => value.toMap()),
      'generativeField':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectStandardOutputConfigurationDocumentGenerativeField,
            Map<String, dynamic>
          >(generativeField, (value) => value.toMap()),
      'outputFormat':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectStandardOutputConfigurationDocumentOutputFormat,
            Map<String, dynamic>
          >(outputFormat, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extraction: pulumi.decodeOptionalObjectInput(
        map['extraction'],
        ProjectStandardOutputConfigurationDocumentExtraction.fromMap,
      ),
      generativeField: pulumi.decodeOptionalObjectInput(
        map['generativeField'],
        ProjectStandardOutputConfigurationDocumentGenerativeField.fromMap,
      ),
      outputFormat: pulumi.decodeOptionalObjectInput(
        map['outputFormat'],
        ProjectStandardOutputConfigurationDocumentOutputFormat.fromMap,
      ),
    );
  }
}
