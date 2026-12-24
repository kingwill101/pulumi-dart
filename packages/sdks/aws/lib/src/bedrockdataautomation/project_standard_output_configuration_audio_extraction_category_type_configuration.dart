// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_standard_output_configuration_audio_extraction_category_type_configuration_transcript.dart';

class const ProjectStandardOutputConfigurationAudioExtractionCategoryTypeConfiguration({
  /// Transcript settings. See `transcript` Block below.
  final pulumi.Input<
    ProjectStandardOutputConfigurationAudioExtractionCategoryTypeConfigurationTranscript?
  >?
  transcript,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'transcript':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectStandardOutputConfigurationAudioExtractionCategoryTypeConfigurationTranscript,
            Map<String, dynamic>
          >(transcript, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      transcript: pulumi.decodeOptionalObjectInput(
        map['transcript'],
        ProjectStandardOutputConfigurationAudioExtractionCategoryTypeConfigurationTranscript
            .fromMap,
      ),
    );
  }
}
