// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_audio_description_audio_normalization_settings.dart';
import 'channel_encoder_settings_audio_description_audio_watermark_settings.dart';
import 'channel_encoder_settings_audio_description_codec_settings.dart';
import 'channel_encoder_settings_audio_description_remix_settings.dart';

class const ChannelEncoderSettingsAudioDescription({
  /// Advanced audio normalization settings. See `audioNormalizationSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsAudioDescriptionAudioNormalizationSettings?
  >?
  audioNormalizationSettings,

  /// Name of the audio selector used as the source for this audio description.
  required final pulumi.Input<String> audioSelectorName,

  /// Applies only if `audioTypeControl` is `useConfigured`. Values for `audioType` are defined in ISO-IEC 13818-1.
  final pulumi.Input<String?>? audioType,

  /// How audio type is determined.
  final pulumi.Input<String?>? audioTypeControl,

  /// Settings to configure one or more solutions that insert audio watermarks in the audio encode. See `audioWatermarkSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsAudioDescriptionAudioWatermarkSettings?
  >?
  audioWatermarkSettings,

  /// Audio codec settings. See `audio_descriptions.codec_settings` Block for details.
  final pulumi.Input<ChannelEncoderSettingsAudioDescriptionCodecSettings?>?
  codecSettings,

  /// ISO 639-2 three-digit code for the language of this audio description.
  final pulumi.Input<String?>? languageCode,

  /// How to handle the audio language code.
  final pulumi.Input<String?>? languageCodeControl,

  /// Name of this audio description.
  required final pulumi.Input<String> name,

  /// Settings to remix the audio. See `remixSettings` Block for details.
  final pulumi.Input<ChannelEncoderSettingsAudioDescriptionRemixSettings?>?
  remixSettings,

  /// Stream name used to identify the audio description.
  final pulumi.Input<String?>? streamName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioNormalizationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsAudioDescriptionAudioNormalizationSettings,
            Map<String, dynamic>
          >(audioNormalizationSettings, (value) => value.toMap()),
      'audioSelectorName': audioSelectorName,
      'audioType': ?audioType,
      'audioTypeControl': ?audioTypeControl,
      'audioWatermarkSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsAudioDescriptionAudioWatermarkSettings,
            Map<String, dynamic>
          >(audioWatermarkSettings, (value) => value.toMap()),
      'codecSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsAudioDescriptionCodecSettings,
            Map<String, dynamic>
          >(codecSettings, (value) => value.toMap()),
      'languageCode': ?languageCode,
      'languageCodeControl': ?languageCodeControl,
      'name': name,
      'remixSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsAudioDescriptionRemixSettings,
            Map<String, dynamic>
          >(remixSettings, (value) => value.toMap()),
      'streamName': ?streamName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioNormalizationSettings: pulumi.decodeOptionalObjectInput(
        map['audioNormalizationSettings'],
        ChannelEncoderSettingsAudioDescriptionAudioNormalizationSettings
            .fromMap,
      ),
      audioSelectorName: pulumi.decodeInput(
        map['audioSelectorName'],
        pulumi.decodeString,
      ),
      audioType: pulumi.decodeOptionalInput(
        map['audioType'],
        pulumi.decodeString,
      ),
      audioTypeControl: pulumi.decodeOptionalInput(
        map['audioTypeControl'],
        pulumi.decodeString,
      ),
      audioWatermarkSettings: pulumi.decodeOptionalObjectInput(
        map['audioWatermarkSettings'],
        ChannelEncoderSettingsAudioDescriptionAudioWatermarkSettings.fromMap,
      ),
      codecSettings: pulumi.decodeOptionalObjectInput(
        map['codecSettings'],
        ChannelEncoderSettingsAudioDescriptionCodecSettings.fromMap,
      ),
      languageCode: pulumi.decodeOptionalInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      languageCodeControl: pulumi.decodeOptionalInput(
        map['languageCodeControl'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      remixSettings: pulumi.decodeOptionalObjectInput(
        map['remixSettings'],
        ChannelEncoderSettingsAudioDescriptionRemixSettings.fromMap,
      ),
      streamName: pulumi.decodeOptionalInput(
        map['streamName'],
        pulumi.decodeString,
      ),
    );
  }
}
