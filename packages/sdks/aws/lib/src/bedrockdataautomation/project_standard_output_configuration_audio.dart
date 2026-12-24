// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_standard_output_configuration_audio_extraction.dart';
import 'project_standard_output_configuration_audio_generative_field.dart';

class const ProjectStandardOutputConfigurationAudio({
  /// Extraction settings. See `standard_output_configuration.video.extraction` Block below.
  final pulumi.Input<ProjectStandardOutputConfigurationAudioExtraction?>?
  extraction,

  /// Generative output settings. See `video.generative_field` Block below.
  final pulumi.Input<ProjectStandardOutputConfigurationAudioGenerativeField?>?
  generativeField,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extraction':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectStandardOutputConfigurationAudioExtraction,
            Map<String, dynamic>
          >(extraction, (value) => value.toMap()),
      'generativeField':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectStandardOutputConfigurationAudioGenerativeField,
            Map<String, dynamic>
          >(generativeField, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extraction: pulumi.decodeOptionalObjectInput(
        map['extraction'],
        ProjectStandardOutputConfigurationAudioExtraction.fromMap,
      ),
      generativeField: pulumi.decodeOptionalObjectInput(
        map['generativeField'],
        ProjectStandardOutputConfigurationAudioGenerativeField.fromMap,
      ),
    );
  }
}
