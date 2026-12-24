// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_video_description_codec_settings_h264_settings_filter_settings_temporal_filter_settings.dart';

class const ChannelEncoderSettingsVideoDescriptionCodecSettingsH264SettingsFilterSettings({
  /// Temporal filter settings. See `temporalFilterSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsVideoDescriptionCodecSettingsH264SettingsFilterSettingsTemporalFilterSettings?
  >?
  temporalFilterSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'temporalFilterSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsVideoDescriptionCodecSettingsH264SettingsFilterSettingsTemporalFilterSettings,
            Map<String, dynamic>
          >(temporalFilterSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      temporalFilterSettings: pulumi.decodeOptionalObjectInput(
        map['temporalFilterSettings'],
        ChannelEncoderSettingsVideoDescriptionCodecSettingsH264SettingsFilterSettingsTemporalFilterSettings
            .fromMap,
      ),
    );
  }
}
