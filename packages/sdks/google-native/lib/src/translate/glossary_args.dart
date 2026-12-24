// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'glossary_input_config.dart';
import 'language_code_pair.dart';
import 'language_codes_set.dart';

/// {@template pulumi_translate_v3_glossary_args_doc}
/// The set of arguments for Glossary.
/// {@endtemplate}
/// {@macro pulumi_translate_v3_glossary_args_doc}
class const GlossaryArgs({
  /// Optional. The display name of the glossary.
  final pulumi.Input<String?>? displayName,

  /// Provides examples to build the glossary from. Total glossary must not exceed 10M Unicode codepoints.
  required final pulumi.Input<GlossaryInputConfig> inputConfig,

  /// Used with equivalent term set glossaries.
  final pulumi.Input<LanguageCodesSet?>? languageCodesSet,

  /// Used with unidirectional glossaries.
  final pulumi.Input<LanguageCodePair?>? languagePair,
  final pulumi.Input<String?>? location,

  /// The resource name of the glossary. Glossary names have the form `projects/{project-number-or-id}/locations/{location-id}/glossaries/{glossary-id}`.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'inputConfig':
          pulumi.Input.mapInputValue<GlossaryInputConfig, Map<String, dynamic>>(
            inputConfig,
            (value) => value.toMap(),
          ),
      'languageCodesSet':
          ?pulumi.Input.mapOptionalInputValue<
            LanguageCodesSet,
            Map<String, dynamic>
          >(languageCodesSet, (value) => value.toMap()),
      'languagePair':
          ?pulumi.Input.mapOptionalInputValue<
            LanguageCodePair,
            Map<String, dynamic>
          >(languagePair, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      inputConfig: pulumi.decodeObjectInput(
        map['inputConfig'],
        GlossaryInputConfig.fromMap,
      ),
      languageCodesSet: pulumi.decodeOptionalObjectInput(
        map['languageCodesSet'],
        LanguageCodesSet.fromMap,
      ),
      languagePair: pulumi.decodeOptionalObjectInput(
        map['languagePair'],
        LanguageCodePair.fromMap,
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
