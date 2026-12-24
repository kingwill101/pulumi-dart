// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_output_group_output_output_settings.dart';

class const ChannelEncoderSettingsOutputGroupOutput({
  /// Names of the audio descriptions used as audio sources for the output.
  final pulumi.Input<List<String>?>? audioDescriptionNames,

  /// Names of the caption descriptions used as caption sources for the output.
  final pulumi.Input<List<String>?>? captionDescriptionNames,

  /// Name used to identify an output.
  final pulumi.Input<String?>? outputName,

  /// Settings for the output. See `outputSettings` Block for details.
  required final pulumi.Input<
    ChannelEncoderSettingsOutputGroupOutputOutputSettings
  >
  outputSettings,

  /// Name of the video description used as the video source for the output.
  final pulumi.Input<String?>? videoDescriptionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'audioDescriptionNames': ?audioDescriptionNames,
      'captionDescriptionNames': ?captionDescriptionNames,
      'outputName': ?outputName,
      'outputSettings':
          pulumi.Input.mapInputValue<
            ChannelEncoderSettingsOutputGroupOutputOutputSettings,
            Map<String, dynamic>
          >(outputSettings, (value) => value.toMap()),
      'videoDescriptionName': ?videoDescriptionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      audioDescriptionNames: pulumi.decodeOptionalInput(
        map['audioDescriptionNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      captionDescriptionNames: pulumi.decodeOptionalInput(
        map['captionDescriptionNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      outputName: pulumi.decodeOptionalInput(
        map['outputName'],
        pulumi.decodeString,
      ),
      outputSettings: pulumi.decodeObjectInput(
        map['outputSettings'],
        ChannelEncoderSettingsOutputGroupOutputOutputSettings.fromMap,
      ),
      videoDescriptionName: pulumi.decodeOptionalInput(
        map['videoDescriptionName'],
        pulumi.decodeString,
      ),
    );
  }
}
