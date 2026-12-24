// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_video_description_codec_settings.dart';

class const ChannelEncoderSettingsVideoDescription({
  /// Video codec settings. See `video_descriptions.codec_settings` Block for details.
  final pulumi.Input<ChannelEncoderSettingsVideoDescriptionCodecSettings?>?
  codecSettings,

  /// Output video height, in pixels.
  final pulumi.Input<int?>? height,

  /// Name of the video description.
  required final pulumi.Input<String> name,

  /// How to respond to the AFD values that might be in the input video.
  final pulumi.Input<String?>? respondToAfd,

  /// Behavior on how to scale.
  final pulumi.Input<String?>? scalingBehavior,

  /// Strength of the anti-alias filter used for scaling.
  final pulumi.Input<int?>? sharpness,

  /// Output video width, in pixels.
  final pulumi.Input<int?>? width,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'codecSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsVideoDescriptionCodecSettings,
            Map<String, dynamic>
          >(codecSettings, (value) => value.toMap()),
      'height': ?height,
      'name': name,
      'respondToAfd': ?respondToAfd,
      'scalingBehavior': ?scalingBehavior,
      'sharpness': ?sharpness,
      'width': ?width,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      codecSettings: pulumi.decodeOptionalObjectInput(
        map['codecSettings'],
        ChannelEncoderSettingsVideoDescriptionCodecSettings.fromMap,
      ),
      height: pulumi.decodeOptionalInput(map['height'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      respondToAfd: pulumi.decodeOptionalInput(
        map['respondToAfd'],
        pulumi.decodeString,
      ),
      scalingBehavior: pulumi.decodeOptionalInput(
        map['scalingBehavior'],
        pulumi.decodeString,
      ),
      sharpness: pulumi.decodeOptionalInput(map['sharpness'], pulumi.decodeInt),
      width: pulumi.decodeOptionalInput(map['width'], pulumi.decodeInt),
    );
  }
}
