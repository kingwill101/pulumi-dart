// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_output_group_output_output_settings_hls_output_settings_hls_settings_audio_only_hls_settings.dart';
import 'channel_encoder_settings_output_group_output_output_settings_hls_output_settings_hls_settings_fmp4_hls_settings.dart';
import 'channel_encoder_settings_output_group_output_output_settings_hls_output_settings_hls_settings_standard_hls_settings.dart';

class const ChannelEncoderSettingsOutputGroupOutputOutputSettingsHlsOutputSettingsHlsSettings({
  /// Audio-only HLS settings. See `audioOnlyHlsSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputOutputSettingsHlsOutputSettingsHlsSettingsAudioOnlyHlsSettings?
  >?
  audioOnlyHlsSettings,

  /// fMP4 HLS settings. See `fmp4HlsSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputOutputSettingsHlsOutputSettingsHlsSettingsFmp4HlsSettings?
  >?
  fmp4HlsSettings,

  /// Frame capture HLS settings. Can be set as an empty block.
  final pulumi.Input<Map<String, dynamic>?>? frameCaptureHlsSettings,

  /// Standard HLS settings. See `standardHlsSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputOutputSettingsHlsOutputSettingsHlsSettingsStandardHlsSettings?
  >?
  standardHlsSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioOnlyHlsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputOutputSettingsHlsOutputSettingsHlsSettingsAudioOnlyHlsSettings,
            Map<String, dynamic>
          >(audioOnlyHlsSettings, (value) => value.toMap()),
      'fmp4HlsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputOutputSettingsHlsOutputSettingsHlsSettingsFmp4HlsSettings,
            Map<String, dynamic>
          >(fmp4HlsSettings, (value) => value.toMap()),
      'frameCaptureHlsSettings': ?frameCaptureHlsSettings,
      'standardHlsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputOutputSettingsHlsOutputSettingsHlsSettingsStandardHlsSettings,
            Map<String, dynamic>
          >(standardHlsSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioOnlyHlsSettings: pulumi.decodeOptionalObjectInput(
        map['audioOnlyHlsSettings'],
        ChannelEncoderSettingsOutputGroupOutputOutputSettingsHlsOutputSettingsHlsSettingsAudioOnlyHlsSettings
            .fromMap,
      ),
      fmp4HlsSettings: pulumi.decodeOptionalObjectInput(
        map['fmp4HlsSettings'],
        ChannelEncoderSettingsOutputGroupOutputOutputSettingsHlsOutputSettingsHlsSettingsFmp4HlsSettings
            .fromMap,
      ),
      frameCaptureHlsSettings: pulumi.decodeOptionalInput(
        map['frameCaptureHlsSettings'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      standardHlsSettings: pulumi.decodeOptionalObjectInput(
        map['standardHlsSettings'],
        ChannelEncoderSettingsOutputGroupOutputOutputSettingsHlsOutputSettingsHlsSettingsStandardHlsSettings
            .fromMap,
      ),
    );
  }
}
