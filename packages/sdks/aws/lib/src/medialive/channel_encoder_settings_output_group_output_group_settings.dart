// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_output_group_output_group_settings_archive_group_setting.dart';
import 'channel_encoder_settings_output_group_output_group_settings_frame_capture_group_settings.dart';
import 'channel_encoder_settings_output_group_output_group_settings_hls_group_settings.dart';
import 'channel_encoder_settings_output_group_output_group_settings_media_package_group_settings.dart';
import 'channel_encoder_settings_output_group_output_group_settings_ms_smooth_group_settings.dart';
import 'channel_encoder_settings_output_group_output_group_settings_rtmp_group_settings.dart';
import 'channel_encoder_settings_output_group_output_group_settings_udp_group_settings.dart';

class const ChannelEncoderSettingsOutputGroupOutputGroupSettings({
  /// Archive group settings. See `archiveGroupSettings` Block for details.
  final pulumi.Input<
    List<
      ChannelEncoderSettingsOutputGroupOutputGroupSettingsArchiveGroupSetting
    >?
  >?
  archiveGroupSettings,

  /// Frame capture group settings. See `frameCaptureGroupSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputGroupSettingsFrameCaptureGroupSettings?
  >?
  frameCaptureGroupSettings,

  /// HLS group settings. See `hlsGroupSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettings?
  >?
  hlsGroupSettings,

  /// Media package group settings. See `mediaPackageGroupSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputGroupSettingsMediaPackageGroupSettings?
  >?
  mediaPackageGroupSettings,

  /// Microsoft Smooth group settings. See `msSmoothGroupSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputGroupSettingsMsSmoothGroupSettings?
  >?
  msSmoothGroupSettings,

  /// Multiplex group settings. Can be set as an empty block.
  final pulumi.Input<Map<String, dynamic>?>? multiplexGroupSettings,

  /// RTMP group settings. See `rtmpGroupSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputGroupSettingsRtmpGroupSettings?
  >?
  rtmpGroupSettings,

  /// UDP group settings. See `udpGroupSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputGroupSettingsUdpGroupSettings?
  >?
  udpGroupSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveGroupSettings':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ChannelEncoderSettingsOutputGroupOutputGroupSettingsArchiveGroupSetting
            >,
            List<Map<String, dynamic>>
          >(
            archiveGroupSettings,
            (value) =>
                pulumi.Input.encodeList<
                  ChannelEncoderSettingsOutputGroupOutputGroupSettingsArchiveGroupSetting,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'frameCaptureGroupSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputGroupSettingsFrameCaptureGroupSettings,
            Map<String, dynamic>
          >(frameCaptureGroupSettings, (value) => value.toMap()),
      'hlsGroupSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettings,
            Map<String, dynamic>
          >(hlsGroupSettings, (value) => value.toMap()),
      'mediaPackageGroupSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputGroupSettingsMediaPackageGroupSettings,
            Map<String, dynamic>
          >(mediaPackageGroupSettings, (value) => value.toMap()),
      'msSmoothGroupSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputGroupSettingsMsSmoothGroupSettings,
            Map<String, dynamic>
          >(msSmoothGroupSettings, (value) => value.toMap()),
      'multiplexGroupSettings': ?multiplexGroupSettings,
      'rtmpGroupSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputGroupSettingsRtmpGroupSettings,
            Map<String, dynamic>
          >(rtmpGroupSettings, (value) => value.toMap()),
      'udpGroupSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputGroupSettingsUdpGroupSettings,
            Map<String, dynamic>
          >(udpGroupSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveGroupSettings: pulumi.decodeOptionalInput(
        map['archiveGroupSettings'],
        (value) => pulumi.decodeObjectList(
          value,
          ChannelEncoderSettingsOutputGroupOutputGroupSettingsArchiveGroupSetting
              .fromMap,
        ),
      ),
      frameCaptureGroupSettings: pulumi.decodeOptionalObjectInput(
        map['frameCaptureGroupSettings'],
        ChannelEncoderSettingsOutputGroupOutputGroupSettingsFrameCaptureGroupSettings
            .fromMap,
      ),
      hlsGroupSettings: pulumi.decodeOptionalObjectInput(
        map['hlsGroupSettings'],
        ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettings
            .fromMap,
      ),
      mediaPackageGroupSettings: pulumi.decodeOptionalObjectInput(
        map['mediaPackageGroupSettings'],
        ChannelEncoderSettingsOutputGroupOutputGroupSettingsMediaPackageGroupSettings
            .fromMap,
      ),
      msSmoothGroupSettings: pulumi.decodeOptionalObjectInput(
        map['msSmoothGroupSettings'],
        ChannelEncoderSettingsOutputGroupOutputGroupSettingsMsSmoothGroupSettings
            .fromMap,
      ),
      multiplexGroupSettings: pulumi.decodeOptionalInput(
        map['multiplexGroupSettings'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      rtmpGroupSettings: pulumi.decodeOptionalObjectInput(
        map['rtmpGroupSettings'],
        ChannelEncoderSettingsOutputGroupOutputGroupSettingsRtmpGroupSettings
            .fromMap,
      ),
      udpGroupSettings: pulumi.decodeOptionalObjectInput(
        map['udpGroupSettings'],
        ChannelEncoderSettingsOutputGroupOutputGroupSettingsUdpGroupSettings
            .fromMap,
      ),
    );
  }
}
