// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_standard_output_configuration_audio.dart';
import 'project_standard_output_configuration_document.dart';
import 'project_standard_output_configuration_image.dart';
import 'project_standard_output_configuration_video.dart';

class const ProjectStandardOutputConfiguration({
  /// Standard output for audio files. See `standard_output_configuration.audio` Block below.
  final pulumi.Input<ProjectStandardOutputConfigurationAudio?>? audio,

  /// Standard output for documents. See `standard_output_configuration.document` Block below.
  final pulumi.Input<ProjectStandardOutputConfigurationDocument?>? document,

  /// Standard output for images. See `standard_output_configuration.image` Block below.
  final pulumi.Input<ProjectStandardOutputConfigurationImage?>? image,

  /// Standard output for videos. See `standard_output_configuration.video` Block below.
  final pulumi.Input<ProjectStandardOutputConfigurationVideo?>? video,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audio':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectStandardOutputConfigurationAudio,
            Map<String, dynamic>
          >(audio, (value) => value.toMap()),
      'document':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectStandardOutputConfigurationDocument,
            Map<String, dynamic>
          >(document, (value) => value.toMap()),
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectStandardOutputConfigurationImage,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'video':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectStandardOutputConfigurationVideo,
            Map<String, dynamic>
          >(video, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audio: pulumi.decodeOptionalObjectInput(
        map['audio'],
        ProjectStandardOutputConfigurationAudio.fromMap,
      ),
      document: pulumi.decodeOptionalObjectInput(
        map['document'],
        ProjectStandardOutputConfigurationDocument.fromMap,
      ),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        ProjectStandardOutputConfigurationImage.fromMap,
      ),
      video: pulumi.decodeOptionalObjectInput(
        map['video'],
        ProjectStandardOutputConfigurationVideo.fromMap,
      ),
    );
  }
}
