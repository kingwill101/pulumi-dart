// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parser_low_code_field_extractors_extractor.dart';
import 'parser_low_code_field_extractors_preprocess_config.dart';

class const ParserLowCodeFieldExtractors({
  /// Whether to append repeated fields or not.
  /// When false, repeated fields will be replaced.
  final pulumi.Input<bool?>? appendRepeatedFields,

  /// List of FieldExtractors.
  /// Structure is documented below.
  final pulumi.Input<List<ParserLowCodeFieldExtractorsExtractor>?>? extractors,

  /// Possible values:
  /// JSON
  /// CSV
  /// XML
  final pulumi.Input<String?>? logFormat,

  /// PreProcessConfig holds the GROK expression to extract the syslog header.
  /// Structure is documented below.
  final pulumi.Input<ParserLowCodeFieldExtractorsPreprocessConfig?>?
  preprocessConfig,

  /// (Output)
  /// CBN snippet generated from field extractors.
  final pulumi.Input<String?>? transformedCbnSnippet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appendRepeatedFields': ?appendRepeatedFields,
      'extractors':
          ?pulumi.Input.mapOptionalInputValue<
            List<ParserLowCodeFieldExtractorsExtractor>,
            List<Map<String, dynamic>>
          >(
            extractors,
            (value) =>
                pulumi.Input.encodeList<
                  ParserLowCodeFieldExtractorsExtractor,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'logFormat': ?logFormat,
      'preprocessConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ParserLowCodeFieldExtractorsPreprocessConfig,
            Map<String, dynamic>
          >(preprocessConfig, (value) => value.toMap()),
      'transformedCbnSnippet': ?transformedCbnSnippet,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appendRepeatedFields: pulumi.decodeOptionalInput(
        map['appendRepeatedFields'],
        pulumi.decodeBool,
      ),
      extractors: pulumi.decodeOptionalInput(
        map['extractors'],
        (value) => pulumi.decodeObjectList(
          value,
          ParserLowCodeFieldExtractorsExtractor.fromMap,
        ),
      ),
      logFormat: pulumi.decodeOptionalInput(
        map['logFormat'],
        pulumi.decodeString,
      ),
      preprocessConfig: pulumi.decodeOptionalObjectInput(
        map['preprocessConfig'],
        ParserLowCodeFieldExtractorsPreprocessConfig.fromMap,
      ),
      transformedCbnSnippet: pulumi.decodeOptionalInput(
        map['transformedCbnSnippet'],
        pulumi.decodeString,
      ),
    );
  }
}
