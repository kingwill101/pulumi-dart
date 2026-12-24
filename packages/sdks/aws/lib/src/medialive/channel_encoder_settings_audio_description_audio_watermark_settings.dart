// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_audio_description_audio_watermark_settings_nielsen_watermarks_settings.dart';

class const ChannelEncoderSettingsAudioDescriptionAudioWatermarkSettings({
  /// Settings to configure Nielsen watermarks in the audio encode. See `nielsenWatermarksSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsAudioDescriptionAudioWatermarkSettingsNielsenWatermarksSettings?
  >?
  nielsenWatermarksSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nielsenWatermarksSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsAudioDescriptionAudioWatermarkSettingsNielsenWatermarksSettings,
            Map<String, dynamic>
          >(nielsenWatermarksSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nielsenWatermarksSettings: pulumi.decodeOptionalObjectInput(
        map['nielsenWatermarksSettings'],
        ChannelEncoderSettingsAudioDescriptionAudioWatermarkSettingsNielsenWatermarksSettings
            .fromMap,
      ),
    );
  }
}
