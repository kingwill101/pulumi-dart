// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CxGenerativeSettingsGenerativeSafetySettingsBannedPhrase({
  /// Language code of the phrase.
  required final pulumi.Input<String> languageCode,

  /// Text input which can be used for prompt or banned phrases.
  required final pulumi.Input<String> text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'languageCode': languageCode, 'text': text};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      languageCode: pulumi.decodeInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
    );
  }
}
