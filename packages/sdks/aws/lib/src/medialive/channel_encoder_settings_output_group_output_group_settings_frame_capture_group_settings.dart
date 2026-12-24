// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_output_group_output_group_settings_frame_capture_group_settings_destination.dart';
import 'channel_encoder_settings_output_group_output_group_settings_frame_capture_group_settings_frame_capture_cdn_settings.dart';

class const ChannelEncoderSettingsOutputGroupOutputGroupSettingsFrameCaptureGroupSettings({
  /// Parameters that identify where to write the frame captures. See `destination` Block for details.
  required final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputGroupSettingsFrameCaptureGroupSettingsDestination
  >
  destination,

  /// Parameters that control the interactions with the CDN. See `frameCaptureCdnSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputGroupSettingsFrameCaptureGroupSettingsFrameCaptureCdnSettings?
  >?
  frameCaptureCdnSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination':
          pulumi.Input.mapInputValue<
            ChannelEncoderSettingsOutputGroupOutputGroupSettingsFrameCaptureGroupSettingsDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
      'frameCaptureCdnSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputGroupSettingsFrameCaptureGroupSettingsFrameCaptureCdnSettings,
            Map<String, dynamic>
          >(frameCaptureCdnSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeObjectInput(
        map['destination'],
        ChannelEncoderSettingsOutputGroupOutputGroupSettingsFrameCaptureGroupSettingsDestination
            .fromMap,
      ),
      frameCaptureCdnSettings: pulumi.decodeOptionalObjectInput(
        map['frameCaptureCdnSettings'],
        ChannelEncoderSettingsOutputGroupOutputGroupSettingsFrameCaptureGroupSettingsFrameCaptureCdnSettings
            .fromMap,
      ),
    );
  }
}
