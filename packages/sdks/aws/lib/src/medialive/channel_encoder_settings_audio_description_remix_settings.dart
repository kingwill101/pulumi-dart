// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_audio_description_remix_settings_channel_mapping.dart';

class const ChannelEncoderSettingsAudioDescriptionRemixSettings({
  /// Mapping of input channels to output channels. See `channelMappings` Block for details.
  required final pulumi.Input<
    List<ChannelEncoderSettingsAudioDescriptionRemixSettingsChannelMapping>
  >
  channelMappings,

  /// Number of input channels to be used.
  final pulumi.Input<int?>? channelsIn,

  /// Number of output channels to be produced.
  final pulumi.Input<int?>? channelsOut,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelMappings':
          pulumi.Input.mapInputValue<
            List<
              ChannelEncoderSettingsAudioDescriptionRemixSettingsChannelMapping
            >,
            List<Map<String, dynamic>>
          >(
            channelMappings,
            (value) =>
                pulumi.Input.encodeList<
                  ChannelEncoderSettingsAudioDescriptionRemixSettingsChannelMapping,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'channelsIn': ?channelsIn,
      'channelsOut': ?channelsOut,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelMappings: pulumi.decodeInput(
        map['channelMappings'],
        (value) => pulumi.decodeObjectList(
          value,
          ChannelEncoderSettingsAudioDescriptionRemixSettingsChannelMapping
              .fromMap,
        ),
      ),
      channelsIn: pulumi.decodeOptionalInput(
        map['channelsIn'],
        pulumi.decodeInt,
      ),
      channelsOut: pulumi.decodeOptionalInput(
        map['channelsOut'],
        pulumi.decodeInt,
      ),
    );
  }
}
