// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelInputAttachmentInputSettingsAudioSelectorSelectorSettingsAudioLanguageSelection({
  /// Three-letter language code from within an audio source.
  required final pulumi.Input<String> languageCode,

  /// How to handle a change in the language of the audio stream after it is selected. When set to `strict`, the transport stream demux strictly identifies audio streams by their language descriptor. If a PMT update occurs such that an audio stream matching the initially selected language is no longer present, then mute is encoded until the language returns. When set to `loose`, the demux chooses another audio stream in the program with the same stream type on a PMT update if it cannot find one with the same language.
  final pulumi.Input<String?>? languageSelectionPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'languageCode': languageCode,
      'languageSelectionPolicy': ?languageSelectionPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      languageCode: pulumi.decodeInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      languageSelectionPolicy: pulumi.decodeOptionalInput(
        map['languageSelectionPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
