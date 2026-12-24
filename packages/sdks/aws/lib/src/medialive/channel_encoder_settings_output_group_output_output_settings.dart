// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_output_group_output_output_settings_archive_output_settings.dart';
import 'channel_encoder_settings_output_group_output_output_settings_frame_capture_output_settings.dart';
import 'channel_encoder_settings_output_group_output_output_settings_hls_output_settings.dart';
import 'channel_encoder_settings_output_group_output_output_settings_ms_smooth_output_settings.dart';
import 'channel_encoder_settings_output_group_output_output_settings_multiplex_output_settings.dart';
import 'channel_encoder_settings_output_group_output_output_settings_rtmp_output_settings.dart';
import 'channel_encoder_settings_output_group_output_output_settings_udp_output_settings.dart';

class const ChannelEncoderSettingsOutputGroupOutputOutputSettings({
  /// Archive output settings. See `archiveOutputSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputOutputSettingsArchiveOutputSettings?
  >?
  archiveOutputSettings,

  /// Frame capture output settings. See `frameCaptureOutputSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputOutputSettingsFrameCaptureOutputSettings?
  >?
  frameCaptureOutputSettings,

  /// HLS output settings. See `hlsOutputSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputOutputSettingsHlsOutputSettings?
  >?
  hlsOutputSettings,

  /// Media package output settings. Can be set as an empty block.
  final pulumi.Input<Map<String, dynamic>?>? mediaPackageOutputSettings,

  /// Microsoft Smooth output settings. See `msSmoothOutputSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputOutputSettingsMsSmoothOutputSettings?
  >?
  msSmoothOutputSettings,

  /// Multiplex output settings. See `multiplexOutputSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputOutputSettingsMultiplexOutputSettings?
  >?
  multiplexOutputSettings,

  /// RTMP output settings. See `rtmpOutputSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputOutputSettingsRtmpOutputSettings?
  >?
  rtmpOutputSettings,

  /// UDP output settings. See `udpOutputSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputOutputSettingsUdpOutputSettings?
  >?
  udpOutputSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveOutputSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputOutputSettingsArchiveOutputSettings,
            Map<String, dynamic>
          >(archiveOutputSettings, (value) => value.toMap()),
      'frameCaptureOutputSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputOutputSettingsFrameCaptureOutputSettings,
            Map<String, dynamic>
          >(frameCaptureOutputSettings, (value) => value.toMap()),
      'hlsOutputSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputOutputSettingsHlsOutputSettings,
            Map<String, dynamic>
          >(hlsOutputSettings, (value) => value.toMap()),
      'mediaPackageOutputSettings': ?mediaPackageOutputSettings,
      'msSmoothOutputSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputOutputSettingsMsSmoothOutputSettings,
            Map<String, dynamic>
          >(msSmoothOutputSettings, (value) => value.toMap()),
      'multiplexOutputSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputOutputSettingsMultiplexOutputSettings,
            Map<String, dynamic>
          >(multiplexOutputSettings, (value) => value.toMap()),
      'rtmpOutputSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputOutputSettingsRtmpOutputSettings,
            Map<String, dynamic>
          >(rtmpOutputSettings, (value) => value.toMap()),
      'udpOutputSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputOutputSettingsUdpOutputSettings,
            Map<String, dynamic>
          >(udpOutputSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveOutputSettings: pulumi.decodeOptionalObjectInput(
        map['archiveOutputSettings'],
        ChannelEncoderSettingsOutputGroupOutputOutputSettingsArchiveOutputSettings
            .fromMap,
      ),
      frameCaptureOutputSettings: pulumi.decodeOptionalObjectInput(
        map['frameCaptureOutputSettings'],
        ChannelEncoderSettingsOutputGroupOutputOutputSettingsFrameCaptureOutputSettings
            .fromMap,
      ),
      hlsOutputSettings: pulumi.decodeOptionalObjectInput(
        map['hlsOutputSettings'],
        ChannelEncoderSettingsOutputGroupOutputOutputSettingsHlsOutputSettings
            .fromMap,
      ),
      mediaPackageOutputSettings: pulumi.decodeOptionalInput(
        map['mediaPackageOutputSettings'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      msSmoothOutputSettings: pulumi.decodeOptionalObjectInput(
        map['msSmoothOutputSettings'],
        ChannelEncoderSettingsOutputGroupOutputOutputSettingsMsSmoothOutputSettings
            .fromMap,
      ),
      multiplexOutputSettings: pulumi.decodeOptionalObjectInput(
        map['multiplexOutputSettings'],
        ChannelEncoderSettingsOutputGroupOutputOutputSettingsMultiplexOutputSettings
            .fromMap,
      ),
      rtmpOutputSettings: pulumi.decodeOptionalObjectInput(
        map['rtmpOutputSettings'],
        ChannelEncoderSettingsOutputGroupOutputOutputSettingsRtmpOutputSettings
            .fromMap,
      ),
      udpOutputSettings: pulumi.decodeOptionalObjectInput(
        map['udpOutputSettings'],
        ChannelEncoderSettingsOutputGroupOutputOutputSettingsUdpOutputSettings
            .fromMap,
      ),
    );
  }
}
