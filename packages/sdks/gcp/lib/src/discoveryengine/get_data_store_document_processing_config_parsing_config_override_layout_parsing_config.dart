// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDataStoreDocumentProcessingConfigParsingConfigOverrideLayoutParsingConfig({
  /// If true, the processed document will be made available for the GetProcessedDocument API.
  required final pulumi.Input<bool> enableGetProcessedDocument,

  /// If true, the LLM based annotation is added to the image during parsing.
  required final pulumi.Input<bool> enableImageAnnotation,

  /// If true, the pdf layout will be refined using an LLM.
  required final pulumi.Input<bool> enableLlmLayoutParsing,

  /// If true, the LLM based annotation is added to the table during parsing.
  required final pulumi.Input<bool> enableTableAnnotation,

  /// List of HTML classes to exclude from the parsed content.
  required final pulumi.Input<List<String>> excludeHtmlClasses,

  /// List of HTML elements to exclude from the parsed content.
  required final pulumi.Input<List<String>> excludeHtmlElements,

  /// List of HTML ids to exclude from the parsed content.
  required final pulumi.Input<List<String>> excludeHtmlIds,

  /// Contains the required structure types to extract from the document. Supported values: 'shareholder-structure'.
  required final pulumi.Input<List<String>> structuredContentTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableGetProcessedDocument': enableGetProcessedDocument,
      'enableImageAnnotation': enableImageAnnotation,
      'enableLlmLayoutParsing': enableLlmLayoutParsing,
      'enableTableAnnotation': enableTableAnnotation,
      'excludeHtmlClasses': excludeHtmlClasses,
      'excludeHtmlElements': excludeHtmlElements,
      'excludeHtmlIds': excludeHtmlIds,
      'structuredContentTypes': structuredContentTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableGetProcessedDocument: pulumi.decodeInput(
        map['enableGetProcessedDocument'],
        pulumi.decodeBool,
      ),
      enableImageAnnotation: pulumi.decodeInput(
        map['enableImageAnnotation'],
        pulumi.decodeBool,
      ),
      enableLlmLayoutParsing: pulumi.decodeInput(
        map['enableLlmLayoutParsing'],
        pulumi.decodeBool,
      ),
      enableTableAnnotation: pulumi.decodeInput(
        map['enableTableAnnotation'],
        pulumi.decodeBool,
      ),
      excludeHtmlClasses: pulumi.decodeInput(
        map['excludeHtmlClasses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      excludeHtmlElements: pulumi.decodeInput(
        map['excludeHtmlElements'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      excludeHtmlIds: pulumi.decodeInput(
        map['excludeHtmlIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      structuredContentTypes: pulumi.decodeInput(
        map['structuredContentTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
