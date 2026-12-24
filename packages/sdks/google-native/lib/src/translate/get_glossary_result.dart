// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'glossary_input_config_response.dart';
import 'language_code_pair_response.dart';
import 'language_codes_set_response.dart';

/// Result data returned by getGlossary.
class const GetGlossaryResult({
  /// Optional. The display name of the glossary.
  final String? displayName,

  /// When the glossary creation was finished.
  final String? endTime,

  /// The number of entries defined in the glossary.
  final int? entryCount,

  /// Provides examples to build the glossary from. Total glossary must not exceed 10M Unicode codepoints.
  final GlossaryInputConfigResponse? inputConfig,

  /// Used with equivalent term set glossaries.
  final LanguageCodesSetResponse? languageCodesSet,

  /// Used with unidirectional glossaries.
  final LanguageCodePairResponse? languagePair,

  /// The resource name of the glossary. Glossary names have the form `projects/{project-number-or-id}/locations/{location-id}/glossaries/{glossary-id}`.
  final String? name,

  /// When CreateGlossary was called.
  final String? submitTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'endTime': ?endTime,
      'entryCount': ?entryCount,
      'inputConfig': ?inputConfig?.toMap(),
      'languageCodesSet': ?languageCodesSet?.toMap(),
      'languagePair': ?languagePair?.toMap(),
      'name': ?name,
      'submitTime': ?submitTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      entryCount: pulumi.decodeOptional(map['entryCount'], pulumi.decodeInt),
      inputConfig: pulumi.decodeNullableObject(
        map['inputConfig'],
        GlossaryInputConfigResponse.fromMap,
      ),
      languageCodesSet: pulumi.decodeNullableObject(
        map['languageCodesSet'],
        LanguageCodesSetResponse.fromMap,
      ),
      languagePair: pulumi.decodeNullableObject(
        map['languagePair'],
        LanguageCodePairResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      submitTime: pulumi.decodeOptional(map['submitTime'], pulumi.decodeString),
    );
  }
}
