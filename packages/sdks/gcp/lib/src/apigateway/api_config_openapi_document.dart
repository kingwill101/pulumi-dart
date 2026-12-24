// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_config_openapi_document_document.dart';

class const ApiConfigOpenapiDocument({
  /// The OpenAPI Specification document file.
  /// Structure is documented below.
  required final pulumi.Input<ApiConfigOpenapiDocumentDocument> document,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'document':
          pulumi.Input.mapInputValue<
            ApiConfigOpenapiDocumentDocument,
            Map<String, dynamic>
          >(document, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      document: pulumi.decodeObjectInput(
        map['document'],
        ApiConfigOpenapiDocumentDocument.fromMap,
      ),
    );
  }
}
