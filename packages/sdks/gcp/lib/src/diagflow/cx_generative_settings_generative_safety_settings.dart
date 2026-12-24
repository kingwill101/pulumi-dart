// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cx_generative_settings_generative_safety_settings_banned_phrase.dart';

class const CxGenerativeSettingsGenerativeSafetySettings({
  /// Banned phrases for generated text.
  /// Structure is documented below.
  final pulumi.Input<
    List<CxGenerativeSettingsGenerativeSafetySettingsBannedPhrase>?
  >?
  bannedPhrases,

  /// Optional. Default phrase match strategy for banned phrases.
  /// See [PhraseMatchStrategy](https://cloud.google.com/dialogflow/cx/docs/reference/rest/v3/GenerativeSettings#phrasematchstrategy) for valid values.
  final pulumi.Input<String?>? defaultBannedPhraseMatchStrategy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bannedPhrases':
          ?pulumi.Input.mapOptionalInputValue<
            List<CxGenerativeSettingsGenerativeSafetySettingsBannedPhrase>,
            List<Map<String, dynamic>>
          >(
            bannedPhrases,
            (value) =>
                pulumi.Input.encodeList<
                  CxGenerativeSettingsGenerativeSafetySettingsBannedPhrase,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'defaultBannedPhraseMatchStrategy': ?defaultBannedPhraseMatchStrategy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bannedPhrases: pulumi.decodeOptionalInput(
        map['bannedPhrases'],
        (value) => pulumi.decodeObjectList(
          value,
          CxGenerativeSettingsGenerativeSafetySettingsBannedPhrase.fromMap,
        ),
      ),
      defaultBannedPhraseMatchStrategy: pulumi.decodeOptionalInput(
        map['defaultBannedPhraseMatchStrategy'],
        pulumi.decodeString,
      ),
    );
  }
}
