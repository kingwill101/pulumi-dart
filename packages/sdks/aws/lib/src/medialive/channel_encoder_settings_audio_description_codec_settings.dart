// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_audio_description_codec_settings_aac_settings.dart';
import 'channel_encoder_settings_audio_description_codec_settings_ac3_settings.dart';
import 'channel_encoder_settings_audio_description_codec_settings_eac3_atmos_settings.dart';
import 'channel_encoder_settings_audio_description_codec_settings_eac3_settings.dart';
import 'channel_encoder_settings_audio_description_codec_settings_mp2_settings.dart';
import 'channel_encoder_settings_audio_description_codec_settings_wav_settings.dart';

class const ChannelEncoderSettingsAudioDescriptionCodecSettings({
  /// AAC settings. See `aacSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsAudioDescriptionCodecSettingsAacSettings?
  >?
  aacSettings,

  /// AC3 settings. See `ac3Settings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsAudioDescriptionCodecSettingsAc3Settings?
  >?
  ac3Settings,

  /// EAC3 Atmos settings. See `eac3AtmosSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsAudioDescriptionCodecSettingsEac3AtmosSettings?
  >?
  eac3AtmosSettings,

  /// EAC3 settings. See `eac3Settings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsAudioDescriptionCodecSettingsEac3Settings?
  >?
  eac3Settings,

  /// MP2 settings. See `mp2Settings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsAudioDescriptionCodecSettingsMp2Settings?
  >?
  mp2Settings,

  /// Pass-through settings. Can be set as an empty block.
  final pulumi.Input<Map<String, dynamic>?>? passThroughSettings,

  /// WAV settings. See `wavSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsAudioDescriptionCodecSettingsWavSettings?
  >?
  wavSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aacSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsAudioDescriptionCodecSettingsAacSettings,
            Map<String, dynamic>
          >(aacSettings, (value) => value.toMap()),
      'ac3Settings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsAudioDescriptionCodecSettingsAc3Settings,
            Map<String, dynamic>
          >(ac3Settings, (value) => value.toMap()),
      'eac3AtmosSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsAudioDescriptionCodecSettingsEac3AtmosSettings,
            Map<String, dynamic>
          >(eac3AtmosSettings, (value) => value.toMap()),
      'eac3Settings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsAudioDescriptionCodecSettingsEac3Settings,
            Map<String, dynamic>
          >(eac3Settings, (value) => value.toMap()),
      'mp2Settings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsAudioDescriptionCodecSettingsMp2Settings,
            Map<String, dynamic>
          >(mp2Settings, (value) => value.toMap()),
      'passThroughSettings': ?passThroughSettings,
      'wavSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsAudioDescriptionCodecSettingsWavSettings,
            Map<String, dynamic>
          >(wavSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aacSettings: pulumi.decodeOptionalObjectInput(
        map['aacSettings'],
        ChannelEncoderSettingsAudioDescriptionCodecSettingsAacSettings.fromMap,
      ),
      ac3Settings: pulumi.decodeOptionalObjectInput(
        map['ac3Settings'],
        ChannelEncoderSettingsAudioDescriptionCodecSettingsAc3Settings.fromMap,
      ),
      eac3AtmosSettings: pulumi.decodeOptionalObjectInput(
        map['eac3AtmosSettings'],
        ChannelEncoderSettingsAudioDescriptionCodecSettingsEac3AtmosSettings
            .fromMap,
      ),
      eac3Settings: pulumi.decodeOptionalObjectInput(
        map['eac3Settings'],
        ChannelEncoderSettingsAudioDescriptionCodecSettingsEac3Settings.fromMap,
      ),
      mp2Settings: pulumi.decodeOptionalObjectInput(
        map['mp2Settings'],
        ChannelEncoderSettingsAudioDescriptionCodecSettingsMp2Settings.fromMap,
      ),
      passThroughSettings: pulumi.decodeOptionalInput(
        map['passThroughSettings'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      wavSettings: pulumi.decodeOptionalObjectInput(
        map['wavSettings'],
        ChannelEncoderSettingsAudioDescriptionCodecSettingsWavSettings.fromMap,
      ),
    );
  }
}
