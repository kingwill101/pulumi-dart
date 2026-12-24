// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_standard_output_configuration_audio_extraction_category_type_configuration_transcript_channel_labeling.dart';
import 'project_standard_output_configuration_audio_extraction_category_type_configuration_transcript_speaker_labeling.dart';

class const ProjectStandardOutputConfigurationAudioExtractionCategoryTypeConfigurationTranscript({
  /// Whether to label audio channels. See `channelLabeling` Block below.
  final pulumi.Input<
    ProjectStandardOutputConfigurationAudioExtractionCategoryTypeConfigurationTranscriptChannelLabeling?
  >?
  channelLabeling,

  /// Whether to label speakers. See `speakerLabeling` Block below.
  final pulumi.Input<
    ProjectStandardOutputConfigurationAudioExtractionCategoryTypeConfigurationTranscriptSpeakerLabeling?
  >?
  speakerLabeling,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelLabeling':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectStandardOutputConfigurationAudioExtractionCategoryTypeConfigurationTranscriptChannelLabeling,
            Map<String, dynamic>
          >(channelLabeling, (value) => value.toMap()),
      'speakerLabeling':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectStandardOutputConfigurationAudioExtractionCategoryTypeConfigurationTranscriptSpeakerLabeling,
            Map<String, dynamic>
          >(speakerLabeling, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelLabeling: pulumi.decodeOptionalObjectInput(
        map['channelLabeling'],
        ProjectStandardOutputConfigurationAudioExtractionCategoryTypeConfigurationTranscriptChannelLabeling
            .fromMap,
      ),
      speakerLabeling: pulumi.decodeOptionalObjectInput(
        map['speakerLabeling'],
        ProjectStandardOutputConfigurationAudioExtractionCategoryTypeConfigurationTranscriptSpeakerLabeling
            .fromMap,
      ),
    );
  }
}
