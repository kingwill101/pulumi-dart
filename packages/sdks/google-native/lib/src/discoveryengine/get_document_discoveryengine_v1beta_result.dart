// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_discoveryengine_v1beta_document_content_response.dart';

/// Result data returned by getDocument.
class const GetDocumentDiscoveryengineV1betaResult({
  /// The unstructured data linked to this document. Content must be set if this document is under a `CONTENT_REQUIRED` data store.
  final GoogleCloudDiscoveryengineV1betaDocumentContentResponse? content,

  /// This field is OUTPUT_ONLY. It contains derived data that are not in the original input document.
  final Map<String, String>? derivedStructData,

  /// The JSON string representation of the document. It should conform to the registered Schema or an `INVALID_ARGUMENT` error is thrown.
  final String? jsonData,

  /// Immutable. The full resource name of the document. Format: `projects/{project}/locations/{location}/collections/{collection}/dataStores/{data_store}/branches/{branch}/documents/{document_id}`. This field must be a UTF-8 encoded string with a length limit of 1024 characters.
  final String? name,

  /// The identifier of the parent document. Currently supports at most two level document hierarchy. Id should conform to [RFC-1034](https://tools.ietf.org/html/rfc1034) standard with a length limit of 63 characters.
  final String? parentDocumentId,

  /// The identifier of the schema located in the same data store.
  final String? schemaId,

  /// The structured JSON data for the document. It should conform to the registered Schema or an `INVALID_ARGUMENT` error is thrown.
  final Map<String, String>? structData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': ?content?.toMap(),
      'derivedStructData': ?derivedStructData,
      'jsonData': ?jsonData,
      'name': ?name,
      'parentDocumentId': ?parentDocumentId,
      'schemaId': ?schemaId,
      'structData': ?structData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeNullableObject(
        map['content'],
        GoogleCloudDiscoveryengineV1betaDocumentContentResponse.fromMap,
      ),
      derivedStructData: pulumi.decodeOptional(
        map['derivedStructData'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      jsonData: pulumi.decodeOptional(map['jsonData'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parentDocumentId: pulumi.decodeOptional(
        map['parentDocumentId'],
        pulumi.decodeString,
      ),
      schemaId: pulumi.decodeOptional(map['schemaId'], pulumi.decodeString),
      structData: pulumi.decodeOptional(
        map['structData'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
