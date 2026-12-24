// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_audio_description_remix_settings_channel_mapping_input_channel_level.dart';

class const ChannelEncoderSettingsAudioDescriptionRemixSettingsChannelMapping({
  /// Levels for each of the input channels. See `inputChannelLevels` Block for details.
  required final pulumi.Input<
    List<
      ChannelEncoderSettingsAudioDescriptionRemixSettingsChannelMappingInputChannelLevel
    >
  >
  inputChannelLevels,

  /// Index of the output channel being produced.
  required final pulumi.Input<int> outputChannel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputChannelLevels':
          pulumi.Input.mapInputValue<
            List<
              ChannelEncoderSettingsAudioDescriptionRemixSettingsChannelMappingInputChannelLevel
            >,
            List<Map<String, dynamic>>
          >(
            inputChannelLevels,
            (value) =>
                pulumi.Input.encodeList<
                  ChannelEncoderSettingsAudioDescriptionRemixSettingsChannelMappingInputChannelLevel,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'outputChannel': outputChannel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputChannelLevels: pulumi.decodeInput(
        map['inputChannelLevels'],
        (value) => pulumi.decodeObjectList(
          value,
          ChannelEncoderSettingsAudioDescriptionRemixSettingsChannelMappingInputChannelLevel
              .fromMap,
        ),
      ),
      outputChannel: pulumi.decodeInput(map['outputChannel'], pulumi.decodeInt),
    );
  }
}
