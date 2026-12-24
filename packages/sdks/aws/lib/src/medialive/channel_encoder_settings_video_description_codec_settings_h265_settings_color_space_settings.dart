// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_video_description_codec_settings_h265_settings_color_space_settings_hdr10_settings.dart';

class const ChannelEncoderSettingsVideoDescriptionCodecSettingsH265SettingsColorSpaceSettings({
  /// Sets the colorspace metadata to be passed through. Can be set as an empty block.
  final pulumi.Input<Map<String, dynamic>?>? colorSpacePassthroughSettings,

  /// Sets the colorspace to Dolby Vision81. Can be set as an empty block.
  final pulumi.Input<Map<String, dynamic>?>? dolbyVision81Settings,

  /// Sets the colorspace to be HDR10. See `hdr10Settings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsVideoDescriptionCodecSettingsH265SettingsColorSpaceSettingsHdr10Settings?
  >?
  hdr10Settings,

  /// Sets the colorspace to Rec. 601. Can be set as an empty block.
  final pulumi.Input<Map<String, dynamic>?>? rec601Settings,

  /// Sets the colorspace to Rec. 709. Can be set as an empty block.
  final pulumi.Input<Map<String, dynamic>?>? rec709Settings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'colorSpacePassthroughSettings': ?colorSpacePassthroughSettings,
      'dolbyVision81Settings': ?dolbyVision81Settings,
      'hdr10Settings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsVideoDescriptionCodecSettingsH265SettingsColorSpaceSettingsHdr10Settings,
            Map<String, dynamic>
          >(hdr10Settings, (value) => value.toMap()),
      'rec601Settings': ?rec601Settings,
      'rec709Settings': ?rec709Settings,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      colorSpacePassthroughSettings: pulumi.decodeOptionalInput(
        map['colorSpacePassthroughSettings'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      dolbyVision81Settings: pulumi.decodeOptionalInput(
        map['dolbyVision81Settings'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      hdr10Settings: pulumi.decodeOptionalObjectInput(
        map['hdr10Settings'],
        ChannelEncoderSettingsVideoDescriptionCodecSettingsH265SettingsColorSpaceSettingsHdr10Settings
            .fromMap,
      ),
      rec601Settings: pulumi.decodeOptionalInput(
        map['rec601Settings'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      rec709Settings: pulumi.decodeOptionalInput(
        map['rec709Settings'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
