// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ChannelEncoderSettingsOutputGroupOutputGroupSettingsHlsGroupSettingsCaptionLanguageMapping({
  /// Caption channel to install in the output.
  required final pulumi.Input<int> captionChannel,

  /// Three-character ISO 639-2 language code.
  required final pulumi.Input<String> languageCode,

  /// Textual description of the language.
  required final pulumi.Input<String> languageDescription,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'captionChannel': captionChannel,
      'languageCode': languageCode,
      'languageDescription': languageDescription,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      captionChannel: pulumi.decodeInput(
        map['captionChannel'],
        pulumi.decodeInt,
      ),
      languageCode: pulumi.decodeInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      languageDescription: pulumi.decodeInput(
        map['languageDescription'],
        pulumi.decodeString,
      ),
    );
  }
}
