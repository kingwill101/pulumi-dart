// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'glossary_input_config_translate_v3beta1.dart';
import 'language_code_pair_translate_v3beta1.dart';
import 'language_codes_set_translate_v3beta1.dart';

/// {@template pulumi_translate_v3beta1_glossary_translate_v3beta1_args_doc}
/// The set of arguments for Glossary.
/// {@endtemplate}
/// {@macro pulumi_translate_v3beta1_glossary_translate_v3beta1_args_doc}
class const GlossaryTranslateV3beta1Args({
  /// Provides examples to build the glossary from. Total glossary must not exceed 10M Unicode codepoints.
  required final pulumi.Input<GlossaryInputConfigTranslateV3beta1> inputConfig,

  /// Used with equivalent term set glossaries.
  final pulumi.Input<LanguageCodesSetTranslateV3beta1?>? languageCodesSet,

  /// Used with unidirectional glossaries.
  final pulumi.Input<LanguageCodePairTranslateV3beta1?>? languagePair,
  final pulumi.Input<String?>? location,

  /// The resource name of the glossary. Glossary names have the form `projects/{project-number-or-id}/locations/{location-id}/glossaries/{glossary-id}`.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inputConfig':
          pulumi.Input.mapInputValue<
            GlossaryInputConfigTranslateV3beta1,
            Map<String, dynamic>
          >(inputConfig, (value) => value.toMap()),
      'languageCodesSet':
          ?pulumi.Input.mapOptionalInputValue<
            LanguageCodesSetTranslateV3beta1,
            Map<String, dynamic>
          >(languageCodesSet, (value) => value.toMap()),
      'languagePair':
          ?pulumi.Input.mapOptionalInputValue<
            LanguageCodePairTranslateV3beta1,
            Map<String, dynamic>
          >(languagePair, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputConfig: pulumi.decodeObjectInput(
        map['inputConfig'],
        GlossaryInputConfigTranslateV3beta1.fromMap,
      ),
      languageCodesSet: pulumi.decodeOptionalObjectInput(
        map['languageCodesSet'],
        LanguageCodesSetTranslateV3beta1.fromMap,
      ),
      languagePair: pulumi.decodeOptionalObjectInput(
        map['languagePair'],
        LanguageCodePairTranslateV3beta1.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
