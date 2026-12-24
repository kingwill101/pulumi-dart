// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'channel_encoder_settings_caption_description_destination_settings.dart';

class const ChannelEncoderSettingsCaptionDescription({
  /// Whether the caption track implements accessibility features such as written descriptions of spoken dialog, music, and sounds.
  final pulumi.Input<String?>? accessibility,

  /// Input caption selector to use as a caption source when generating output captions. Must match a caption selector name.
  required final pulumi.Input<String> captionSelectorName,

  /// Additional settings for the captions destination that depend on the destination type. See `destinationSettings` Block for details.
  final pulumi.Input<
    ChannelEncoderSettingsCaptionDescriptionDestinationSettings?
  >?
  destinationSettings,

  /// ISO 639-2 three-digit code.
  final pulumi.Input<String?>? languageCode,

  /// Human-readable information to indicate the captions available for players. For example, English or Spanish.
  final pulumi.Input<String?>? languageDescription,

  /// Name of the caption description. Used to associate a caption description with an output. Must be unique within an event.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessibility': ?accessibility,
      'captionSelectorName': captionSelectorName,
      'destinationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ChannelEncoderSettingsCaptionDescriptionDestinationSettings,
            Map<String, dynamic>
          >(destinationSettings, (value) => value.toMap()),
      'languageCode': ?languageCode,
      'languageDescription': ?languageDescription,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessibility: pulumi.decodeOptionalInput(
        map['accessibility'],
        pulumi.decodeString,
      ),
      captionSelectorName: pulumi.decodeInput(
        map['captionSelectorName'],
        pulumi.decodeString,
      ),
      destinationSettings: pulumi.decodeOptionalObjectInput(
        map['destinationSettings'],
        ChannelEncoderSettingsCaptionDescriptionDestinationSettings.fromMap,
      ),
      languageCode: pulumi.decodeOptionalInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      languageDescription: pulumi.decodeOptionalInput(
        map['languageDescription'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
