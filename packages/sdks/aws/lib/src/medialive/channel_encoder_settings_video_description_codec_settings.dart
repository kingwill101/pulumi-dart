// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_video_description_codec_settings_frame_capture_settings.dart';
import 'channel_encoder_settings_video_description_codec_settings_h264_settings.dart';
import 'channel_encoder_settings_video_description_codec_settings_h265_settings.dart';

class const ChannelEncoderSettingsVideoDescriptionCodecSettings({
  /// Frame capture settings. See `frameCaptureSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsVideoDescriptionCodecSettingsFrameCaptureSettings?
  >?
  frameCaptureSettings,

  /// H264 settings. See `h264Settings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsVideoDescriptionCodecSettingsH264Settings?
  >?
  h264Settings,

  /// H265 settings. See `h265Settings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsVideoDescriptionCodecSettingsH265Settings?
  >?
  h265Settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frameCaptureSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsVideoDescriptionCodecSettingsFrameCaptureSettings,
            Map<String, dynamic>
          >(frameCaptureSettings, (value) => value.toMap()),
      'h264Settings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsVideoDescriptionCodecSettingsH264Settings,
            Map<String, dynamic>
          >(h264Settings, (value) => value.toMap()),
      'h265Settings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsVideoDescriptionCodecSettingsH265Settings,
            Map<String, dynamic>
          >(h265Settings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frameCaptureSettings: pulumi.decodeOptionalObjectInput(
        map['frameCaptureSettings'],
        ChannelEncoderSettingsVideoDescriptionCodecSettingsFrameCaptureSettings
            .fromMap,
      ),
      h264Settings: pulumi.decodeOptionalObjectInput(
        map['h264Settings'],
        ChannelEncoderSettingsVideoDescriptionCodecSettingsH264Settings.fromMap,
      ),
      h265Settings: pulumi.decodeOptionalObjectInput(
        map['h265Settings'],
        ChannelEncoderSettingsVideoDescriptionCodecSettingsH265Settings.fromMap,
      ),
    );
  }
}
