// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_output_group_output_output_settings_hls_output_settings_hls_settings_audio_only_hls_settings_audio_only_image.dart';

class const ChannelEncoderSettingsOutputGroupOutputOutputSettingsHlsOutputSettingsHlsSettingsAudioOnlyHlsSettings({
  /// Group to which the audio rendition belongs.
  final pulumi.Input<String?>? audioGroupId,

  /// Image for an audio-only output. See `audioOnlyImage` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputOutputSettingsHlsOutputSettingsHlsSettingsAudioOnlyHlsSettingsAudioOnlyImage?
  >?
  audioOnlyImage,

  /// Four types of audio-only tracks.
  final pulumi.Input<String?>? audioTrackType,

  /// Whether the stream is an audio-only stream.
  final pulumi.Input<String?>? segmentType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioGroupId': ?audioGroupId,
      'audioOnlyImage':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputOutputSettingsHlsOutputSettingsHlsSettingsAudioOnlyHlsSettingsAudioOnlyImage,
            Map<String, dynamic>
          >(audioOnlyImage, (value) => value.toMap()),
      'audioTrackType': ?audioTrackType,
      'segmentType': ?segmentType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioGroupId: pulumi.decodeOptionalInput(
        map['audioGroupId'],
        pulumi.decodeString,
      ),
      audioOnlyImage: pulumi.decodeOptionalObjectInput(
        map['audioOnlyImage'],
        ChannelEncoderSettingsOutputGroupOutputOutputSettingsHlsOutputSettingsHlsSettingsAudioOnlyHlsSettingsAudioOnlyImage
            .fromMap,
      ),
      audioTrackType: pulumi.decodeOptionalInput(
        map['audioTrackType'],
        pulumi.decodeString,
      ),
      segmentType: pulumi.decodeOptionalInput(
        map['segmentType'],
        pulumi.decodeString,
      ),
    );
  }
}
