// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_audio_description_audio_watermark_settings_nielsen_watermarks_settings_nielsen_cbet_settings.dart';
import 'channel_encoder_settings_audio_description_audio_watermark_settings_nielsen_watermarks_settings_nielsen_naes_ii_nw_setting.dart';

class const ChannelEncoderSettingsAudioDescriptionAudioWatermarkSettingsNielsenWatermarksSettings({
  /// Settings to insert watermarks of type Nielsen CBET. See `nielsenCbetSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsAudioDescriptionAudioWatermarkSettingsNielsenWatermarksSettingsNielsenCbetSettings?
  >?
  nielsenCbetSettings,

  /// Distribution types to assign to the watermarks. Options are `PROGRAM_CONTENT` and `FINAL_DISTRIBUTOR`.
  final pulumi.Input<String?>? nielsenDistributionType,

  /// Settings to insert watermarks of type Nielsen NAES, II (N2) and Nielsen NAES VI (NW). See `nielsenNaesIiNwSettings` Block for details.
  final pulumi.Input<
    List<
      ChannelEncoderSettingsAudioDescriptionAudioWatermarkSettingsNielsenWatermarksSettingsNielsenNaesIiNwSetting
    >?
  >?
  nielsenNaesIiNwSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nielsenCbetSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsAudioDescriptionAudioWatermarkSettingsNielsenWatermarksSettingsNielsenCbetSettings,
            Map<String, dynamic>
          >(nielsenCbetSettings, (value) => value.toMap()),
      'nielsenDistributionType': ?nielsenDistributionType,
      'nielsenNaesIiNwSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ChannelEncoderSettingsAudioDescriptionAudioWatermarkSettingsNielsenWatermarksSettingsNielsenNaesIiNwSetting
            >,
            List<Map<String, dynamic>>
          >(
            nielsenNaesIiNwSettings,
            (value) =>
                pulumi.Input.encodeList<
                  ChannelEncoderSettingsAudioDescriptionAudioWatermarkSettingsNielsenWatermarksSettingsNielsenNaesIiNwSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nielsenCbetSettings: pulumi.decodeOptionalObjectInput(
        map['nielsenCbetSettings'],
        ChannelEncoderSettingsAudioDescriptionAudioWatermarkSettingsNielsenWatermarksSettingsNielsenCbetSettings
            .fromMap,
      ),
      nielsenDistributionType: pulumi.decodeOptionalInput(
        map['nielsenDistributionType'],
        pulumi.decodeString,
      ),
      nielsenNaesIiNwSettings: pulumi.decodeOptionalInput(
        map['nielsenNaesIiNwSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          ChannelEncoderSettingsAudioDescriptionAudioWatermarkSettingsNielsenWatermarksSettingsNielsenNaesIiNwSetting
              .fromMap,
        ),
      ),
    );
  }
}
