// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetVoicesVoice({
  /// Additional codes for languages available for the specified voice in addition to its default language.
  required final pulumi.Input<List<String>> additionalLanguageCodes,

  /// Gender of the voice.
  required final pulumi.Input<String> gender,

  /// Amazon Polly assigned voice ID.
  required final pulumi.Input<String> id,

  /// Language identification tag for filtering the list of voices returned. If not specified, all available voices are returned.
  required final pulumi.Input<String> languageCode,

  /// Human readable name of the language in English.
  required final pulumi.Input<String> languageName,

  /// Name of the voice.
  required final pulumi.Input<String> name,

  /// Engines supported by a given voice.
  required final pulumi.Input<List<String>> supportedEngines,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalLanguageCodes': additionalLanguageCodes,
      'gender': gender,
      'id': id,
      'languageCode': languageCode,
      'languageName': languageName,
      'name': name,
      'supportedEngines': supportedEngines,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalLanguageCodes: pulumi.decodeInput(
        map['additionalLanguageCodes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      gender: pulumi.decodeInput(map['gender'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      languageCode: pulumi.decodeInput(
        map['languageCode'],
        pulumi.decodeString,
      ),
      languageName: pulumi.decodeInput(
        map['languageName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      supportedEngines: pulumi.decodeInput(
        map['supportedEngines'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
