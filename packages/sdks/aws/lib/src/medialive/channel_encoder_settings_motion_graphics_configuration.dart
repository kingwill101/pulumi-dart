// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_motion_graphics_configuration_motion_graphics_settings.dart';

class const ChannelEncoderSettingsMotionGraphicsConfiguration({
  /// Whether to activate motion graphics insertion.
  final pulumi.Input<String?>? motionGraphicsInsertion,

  /// Motion graphics settings. See `motionGraphicsSettings` Block for details.
  required final pulumi.Input<
    ChannelEncoderSettingsMotionGraphicsConfigurationMotionGraphicsSettings
  >
  motionGraphicsSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'motionGraphicsInsertion': ?motionGraphicsInsertion,
      'motionGraphicsSettings':
          pulumi.Input.mapInputValue<
            ChannelEncoderSettingsMotionGraphicsConfigurationMotionGraphicsSettings,
            Map<String, dynamic>
          >(motionGraphicsSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      motionGraphicsInsertion: pulumi.decodeOptionalInput(
        map['motionGraphicsInsertion'],
        pulumi.decodeString,
      ),
      motionGraphicsSettings: pulumi.decodeObjectInput(
        map['motionGraphicsSettings'],
        ChannelEncoderSettingsMotionGraphicsConfigurationMotionGraphicsSettings
            .fromMap,
      ),
    );
  }
}
