// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_discoveryengine_v1beta_document_content.dart';

/// {@template pulumi_discoveryengine_v1beta_document_discoveryengine_v1beta_args_doc}
/// The set of arguments for Document.
/// {@endtemplate}
/// {@macro pulumi_discoveryengine_v1beta_document_discoveryengine_v1beta_args_doc}
class const DocumentDiscoveryengineV1betaArgs({
  required final pulumi.Input<String> branchId,
  required final pulumi.Input<String> collectionId,

  /// The unstructured data linked to this document. Content must be set if this document is under a `CONTENT_REQUIRED` data store.
  final pulumi.Input<GoogleCloudDiscoveryengineV1betaDocumentContent?>? content,
  required final pulumi.Input<String> dataStoreId,

  /// Required. The ID to use for the Document, which will become the final component of the Document.name. If the caller does not have permission to create the Document, regardless of whether or not it exists, a `PERMISSION_DENIED` error is returned. This field must be unique among all Documents with the same parent. Otherwise, an `ALREADY_EXISTS` error is returned. This field must conform to [RFC-1034](https://tools.ietf.org/html/rfc1034) standard with a length limit of 63 characters. Otherwise, an `INVALID_ARGUMENT` error is returned.
  required final pulumi.Input<String> documentId,

  /// Immutable. The identifier of the document. Id should conform to [RFC-1034](https://tools.ietf.org/html/rfc1034) standard with a length limit of 63 characters.
  final pulumi.Input<String?>? id,

  /// The JSON string representation of the document. It should conform to the registered Schema or an `INVALID_ARGUMENT` error is thrown.
  final pulumi.Input<String?>? jsonData,
  final pulumi.Input<String?>? location,

  /// Immutable. The full resource name of the document. Format: `projects/{project}/locations/{location}/collections/{collection}/dataStores/{data_store}/branches/{branch}/documents/{document_id}`. This field must be a UTF-8 encoded string with a length limit of 1024 characters.
  final pulumi.Input<String?>? name,

  /// The identifier of the parent document. Currently supports at most two level document hierarchy. Id should conform to [RFC-1034](https://tools.ietf.org/html/rfc1034) standard with a length limit of 63 characters.
  final pulumi.Input<String?>? parentDocumentId,
  final pulumi.Input<String?>? project,

  /// The identifier of the schema located in the same data store.
  final pulumi.Input<String?>? schemaId,

  /// The structured JSON data for the document. It should conform to the registered Schema or an `INVALID_ARGUMENT` error is thrown.
  final pulumi.Input<Map<String, String>?>? structData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branchId': branchId,
      'collectionId': collectionId,
      'content':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDiscoveryengineV1betaDocumentContent,
            Map<String, dynamic>
          >(content, (value) => value.toMap()),
      'dataStoreId': dataStoreId,
      'documentId': documentId,
      'id': ?id,
      'jsonData': ?jsonData,
      'location': ?location,
      'name': ?name,
      'parentDocumentId': ?parentDocumentId,
      'project': ?project,
      'schemaId': ?schemaId,
      'structData': ?structData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branchId: pulumi.decodeInput(map['branchId'], pulumi.decodeString),
      collectionId: pulumi.decodeInput(
        map['collectionId'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeOptionalObjectInput(
        map['content'],
        GoogleCloudDiscoveryengineV1betaDocumentContent.fromMap,
      ),
      dataStoreId: pulumi.decodeInput(map['dataStoreId'], pulumi.decodeString),
      documentId: pulumi.decodeInput(map['documentId'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      jsonData: pulumi.decodeOptionalInput(
        map['jsonData'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parentDocumentId: pulumi.decodeOptionalInput(
        map['parentDocumentId'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      schemaId: pulumi.decodeOptionalInput(
        map['schemaId'],
        pulumi.decodeString,
      ),
      structData: pulumi.decodeOptionalInput(
        map['structData'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
