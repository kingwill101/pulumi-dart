// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_output_group_output_output_settings_multiplex_output_settings_destination.dart';

class const ChannelEncoderSettingsOutputGroupOutputOutputSettingsMultiplexOutputSettings({
  /// Multiplex destination. See `destination` Block for details.
  required final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputOutputSettingsMultiplexOutputSettingsDestination
  >
  destination,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination':
          pulumi.Input.mapInputValue<
            ChannelEncoderSettingsOutputGroupOutputOutputSettingsMultiplexOutputSettingsDestination,
            Map<String, dynamic>
          >(destination, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeObjectInput(
        map['destination'],
        ChannelEncoderSettingsOutputGroupOutputOutputSettingsMultiplexOutputSettingsDestination
            .fromMap,
      ),
    );
  }
}
