// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_caption_description_destination_settings_burn_in_destination_settings.dart';
import 'channel_encoder_settings_caption_description_destination_settings_dvb_sub_destination_settings.dart';
import 'channel_encoder_settings_caption_description_destination_settings_ebu_tt_ddestination_settings.dart';
import 'channel_encoder_settings_caption_description_destination_settings_ttml_destination_settings.dart';
import 'channel_encoder_settings_caption_description_destination_settings_webvtt_destination_settings.dart';

class const ChannelEncoderSettingsCaptionDescriptionDestinationSettings({
  /// ARIB destination settings. Can be set as an empty block.
  final pulumi.Input<Map<String, dynamic>?>? aribDestinationSettings,

  /// Burn-in destination settings. See `burnInDestinationSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsCaptionDescriptionDestinationSettingsBurnInDestinationSettings?
  >?
  burnInDestinationSettings,

  /// DVB Sub destination settings. See `dvbSubDestinationSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsCaptionDescriptionDestinationSettingsDvbSubDestinationSettings?
  >?
  dvbSubDestinationSettings,

  /// EBU TT D destination settings. See `ebuTtDDestinationSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsCaptionDescriptionDestinationSettingsEbuTtDDestinationSettings?
  >?
  ebuTtDDestinationSettings,

  /// Embedded destination settings. Can be set as an empty block.
  final pulumi.Input<Map<String, dynamic>?>? embeddedDestinationSettings,

  /// Embedded Plus SCTE-20 destination settings. Can be set as an empty block.
  final pulumi.Input<Map<String, dynamic>?>?
  embeddedPlusScte20DestinationSettings,

  /// RTMP caption info destination settings. Can be set as an empty block.
  final pulumi.Input<Map<String, dynamic>?>? rtmpCaptionInfoDestinationSettings,

  /// SCTE-20 Plus Embedded destination settings. Can be set as an empty block.
  final pulumi.Input<Map<String, dynamic>?>?
  scte20PlusEmbeddedDestinationSettings,

  /// SCTE-27 destination settings. Can be set as an empty block.
  final pulumi.Input<Map<String, dynamic>?>? scte27DestinationSettings,

  /// SMPTE TT destination settings. Can be set as an empty block.
  final pulumi.Input<Map<String, dynamic>?>? smpteTtDestinationSettings,

  /// Teletext destination settings. Can be set as an empty block.
  final pulumi.Input<Map<String, dynamic>?>? teletextDestinationSettings,

  /// TTML destination settings. See `ttmlDestinationSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsCaptionDescriptionDestinationSettingsTtmlDestinationSettings?
  >?
  ttmlDestinationSettings,

  /// WebVTT destination settings. See `webvttDestinationSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsCaptionDescriptionDestinationSettingsWebvttDestinationSettings?
  >?
  webvttDestinationSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aribDestinationSettings': ?aribDestinationSettings,
      'burnInDestinationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsCaptionDescriptionDestinationSettingsBurnInDestinationSettings,
            Map<String, dynamic>
          >(burnInDestinationSettings, (value) => value.toMap()),
      'dvbSubDestinationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsCaptionDescriptionDestinationSettingsDvbSubDestinationSettings,
            Map<String, dynamic>
          >(dvbSubDestinationSettings, (value) => value.toMap()),
      'ebuTtDDestinationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsCaptionDescriptionDestinationSettingsEbuTtDDestinationSettings,
            Map<String, dynamic>
          >(ebuTtDDestinationSettings, (value) => value.toMap()),
      'embeddedDestinationSettings': ?embeddedDestinationSettings,
      'embeddedPlusScte20DestinationSettings':
          ?embeddedPlusScte20DestinationSettings,
      'rtmpCaptionInfoDestinationSettings': ?rtmpCaptionInfoDestinationSettings,
      'scte20PlusEmbeddedDestinationSettings':
          ?scte20PlusEmbeddedDestinationSettings,
      'scte27DestinationSettings': ?scte27DestinationSettings,
      'smpteTtDestinationSettings': ?smpteTtDestinationSettings,
      'teletextDestinationSettings': ?teletextDestinationSettings,
      'ttmlDestinationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsCaptionDescriptionDestinationSettingsTtmlDestinationSettings,
            Map<String, dynamic>
          >(ttmlDestinationSettings, (value) => value.toMap()),
      'webvttDestinationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsCaptionDescriptionDestinationSettingsWebvttDestinationSettings,
            Map<String, dynamic>
          >(webvttDestinationSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aribDestinationSettings: pulumi.decodeOptionalInput(
        map['aribDestinationSettings'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      burnInDestinationSettings: pulumi.decodeOptionalObjectInput(
        map['burnInDestinationSettings'],
        ChannelEncoderSettingsCaptionDescriptionDestinationSettingsBurnInDestinationSettings
            .fromMap,
      ),
      dvbSubDestinationSettings: pulumi.decodeOptionalObjectInput(
        map['dvbSubDestinationSettings'],
        ChannelEncoderSettingsCaptionDescriptionDestinationSettingsDvbSubDestinationSettings
            .fromMap,
      ),
      ebuTtDDestinationSettings: pulumi.decodeOptionalObjectInput(
        map['ebuTtDDestinationSettings'],
        ChannelEncoderSettingsCaptionDescriptionDestinationSettingsEbuTtDDestinationSettings
            .fromMap,
      ),
      embeddedDestinationSettings: pulumi.decodeOptionalInput(
        map['embeddedDestinationSettings'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      embeddedPlusScte20DestinationSettings: pulumi.decodeOptionalInput(
        map['embeddedPlusScte20DestinationSettings'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      rtmpCaptionInfoDestinationSettings: pulumi.decodeOptionalInput(
        map['rtmpCaptionInfoDestinationSettings'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      scte20PlusEmbeddedDestinationSettings: pulumi.decodeOptionalInput(
        map['scte20PlusEmbeddedDestinationSettings'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      scte27DestinationSettings: pulumi.decodeOptionalInput(
        map['scte27DestinationSettings'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      smpteTtDestinationSettings: pulumi.decodeOptionalInput(
        map['smpteTtDestinationSettings'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      teletextDestinationSettings: pulumi.decodeOptionalInput(
        map['teletextDestinationSettings'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      ttmlDestinationSettings: pulumi.decodeOptionalObjectInput(
        map['ttmlDestinationSettings'],
        ChannelEncoderSettingsCaptionDescriptionDestinationSettingsTtmlDestinationSettings
            .fromMap,
      ),
      webvttDestinationSettings: pulumi.decodeOptionalObjectInput(
        map['webvttDestinationSettings'],
        ChannelEncoderSettingsCaptionDescriptionDestinationSettingsWebvttDestinationSettings
            .fromMap,
      ),
    );
  }
}
