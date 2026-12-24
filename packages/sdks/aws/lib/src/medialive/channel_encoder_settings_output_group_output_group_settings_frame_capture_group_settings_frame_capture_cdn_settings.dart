// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_output_group_output_group_settings_frame_capture_group_settings_frame_capture_cdn_settings_frame_capture_s3_settings.dart';

class const ChannelEncoderSettingsOutputGroupOutputGroupSettingsFrameCaptureGroupSettingsFrameCaptureCdnSettings({
  /// Frame capture S3 settings. See `frameCaptureS3Settings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputGroupSettingsFrameCaptureGroupSettingsFrameCaptureCdnSettingsFrameCaptureS3Settings?
  >?
  frameCaptureS3Settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frameCaptureS3Settings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsOutputGroupOutputGroupSettingsFrameCaptureGroupSettingsFrameCaptureCdnSettingsFrameCaptureS3Settings,
            Map<String, dynamic>
          >(frameCaptureS3Settings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frameCaptureS3Settings: pulumi.decodeOptionalObjectInput(
        map['frameCaptureS3Settings'],
        ChannelEncoderSettingsOutputGroupOutputGroupSettingsFrameCaptureGroupSettingsFrameCaptureCdnSettingsFrameCaptureS3Settings
            .fromMap,
      ),
    );
  }
}
