// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parser_extension_field_extractors_extractor.dart';
import 'parser_extension_field_extractors_preprocess_config.dart';

class const ParserExtensionFieldExtractors({
  /// Whether to append repeated fields or not.
  /// When false, repeated fields will be replaced.
  final pulumi.Input<bool?>? appendRepeatedFields,

  /// List of FieldExtractors.
  /// Structure is documented below.
  final pulumi.Input<List<ParserExtensionFieldExtractorsExtractor>?>?
  extractors,

  /// Possible values:
  /// JSON
  /// CSV
  /// XML
  final pulumi.Input<String?>? logFormat,

  /// PreProcessConfig holds the GROK expression to extract the syslog header.
  /// Structure is documented below.
  final pulumi.Input<ParserExtensionFieldExtractorsPreprocessConfig?>?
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
            List<ParserExtensionFieldExtractorsExtractor>,
            List<Map<String, dynamic>>
          >(
            extractors,
            (value) =>
                pulumi.Input.encodeList<
                  ParserExtensionFieldExtractorsExtractor,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'logFormat': ?logFormat,
      'preprocessConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ParserExtensionFieldExtractorsPreprocessConfig,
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
          ParserExtensionFieldExtractorsExtractor.fromMap,
        ),
      ),
      logFormat: pulumi.decodeOptionalInput(
        map['logFormat'],
        pulumi.decodeString,
      ),
      preprocessConfig: pulumi.decodeOptionalObjectInput(
        map['preprocessConfig'],
        ParserExtensionFieldExtractorsPreprocessConfig.fromMap,
      ),
      transformedCbnSnippet: pulumi.decodeOptionalInput(
        map['transformedCbnSnippet'],
        pulumi.decodeString,
      ),
    );
  }
}
