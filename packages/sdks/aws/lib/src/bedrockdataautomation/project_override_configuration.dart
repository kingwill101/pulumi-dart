// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_override_configuration_audio.dart';
import 'project_override_configuration_document.dart';
import 'project_override_configuration_image.dart';
import 'project_override_configuration_modality_routing.dart';
import 'project_override_configuration_video.dart';

class const ProjectOverrideConfiguration({
  /// Overrides for audio files. See `override_configuration.audio` Block below.
  final pulumi.Input<ProjectOverrideConfigurationAudio?>? audio,

  /// Overrides for documents. See `override_configuration.document` Block below.
  final pulumi.Input<ProjectOverrideConfigurationDocument?>? document,

  /// Overrides for images. See `override_configuration.image` Block below.
  final pulumi.Input<ProjectOverrideConfigurationImage?>? image,

  /// Modality to process each file type as. See `modalityRouting` Block below.
  final pulumi.Input<ProjectOverrideConfigurationModalityRouting?>?
  modalityRouting,

  /// Overrides for videos. See `override_configuration.video` Block below.
  final pulumi.Input<ProjectOverrideConfigurationVideo?>? video,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audio':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectOverrideConfigurationAudio,
            Map<String, dynamic>
          >(audio, (value) => value.toMap()),
      'document':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectOverrideConfigurationDocument,
            Map<String, dynamic>
          >(document, (value) => value.toMap()),
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectOverrideConfigurationImage,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'modalityRouting':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectOverrideConfigurationModalityRouting,
            Map<String, dynamic>
          >(modalityRouting, (value) => value.toMap()),
      'video':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectOverrideConfigurationVideo,
            Map<String, dynamic>
          >(video, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audio: pulumi.decodeOptionalObjectInput(
        map['audio'],
        ProjectOverrideConfigurationAudio.fromMap,
      ),
      document: pulumi.decodeOptionalObjectInput(
        map['document'],
        ProjectOverrideConfigurationDocument.fromMap,
      ),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        ProjectOverrideConfigurationImage.fromMap,
      ),
      modalityRouting: pulumi.decodeOptionalObjectInput(
        map['modalityRouting'],
        ProjectOverrideConfigurationModalityRouting.fromMap,
      ),
      video: pulumi.decodeOptionalObjectInput(
        map['video'],
        ProjectOverrideConfigurationVideo.fromMap,
      ),
    );
  }
}
