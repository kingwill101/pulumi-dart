// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataStoreDocumentProcessingConfigParsingConfigOverrideLayoutParsingConfig({
  /// If true, the processed document will be made available for the GetProcessedDocument API.
  final pulumi.Input<bool?>? enableGetProcessedDocument,

  /// If true, the LLM based annotation is added to the image during parsing.
  final pulumi.Input<bool?>? enableImageAnnotation,

  /// If true, the pdf layout will be refined using an LLM.
  final pulumi.Input<bool?>? enableLlmLayoutParsing,

  /// If true, the LLM based annotation is added to the table during parsing.
  final pulumi.Input<bool?>? enableTableAnnotation,

  /// List of HTML classes to exclude from the parsed content.
  final pulumi.Input<List<String>?>? excludeHtmlClasses,

  /// List of HTML elements to exclude from the parsed content.
  final pulumi.Input<List<String>?>? excludeHtmlElements,

  /// List of HTML ids to exclude from the parsed content.
  final pulumi.Input<List<String>?>? excludeHtmlIds,

  /// Contains the required structure types to extract from the document. Supported values: `shareholder-structure`.
  final pulumi.Input<List<String>?>? structuredContentTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableGetProcessedDocument': ?enableGetProcessedDocument,
      'enableImageAnnotation': ?enableImageAnnotation,
      'enableLlmLayoutParsing': ?enableLlmLayoutParsing,
      'enableTableAnnotation': ?enableTableAnnotation,
      'excludeHtmlClasses': ?excludeHtmlClasses,
      'excludeHtmlElements': ?excludeHtmlElements,
      'excludeHtmlIds': ?excludeHtmlIds,
      'structuredContentTypes': ?structuredContentTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableGetProcessedDocument: pulumi.decodeOptionalInput(
        map['enableGetProcessedDocument'],
        pulumi.decodeBool,
      ),
      enableImageAnnotation: pulumi.decodeOptionalInput(
        map['enableImageAnnotation'],
        pulumi.decodeBool,
      ),
      enableLlmLayoutParsing: pulumi.decodeOptionalInput(
        map['enableLlmLayoutParsing'],
        pulumi.decodeBool,
      ),
      enableTableAnnotation: pulumi.decodeOptionalInput(
        map['enableTableAnnotation'],
        pulumi.decodeBool,
      ),
      excludeHtmlClasses: pulumi.decodeOptionalInput(
        map['excludeHtmlClasses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      excludeHtmlElements: pulumi.decodeOptionalInput(
        map['excludeHtmlElements'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      excludeHtmlIds: pulumi.decodeOptionalInput(
        map['excludeHtmlIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      structuredContentTypes: pulumi.decodeOptionalInput(
        map['structuredContentTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
