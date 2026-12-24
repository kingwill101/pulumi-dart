import 'package:pulumi/pulumi.dart' as pulumi;

import 'document_discoveryengine_v1beta_args.dart';
import 'google_cloud_discoveryengine_v1beta_document_content_response.dart';

/// Creates a Document.
class DocumentDiscoveryengineV1beta extends pulumi.CustomResource {
  late final pulumi.Output<String> branchId;
  late final pulumi.Output<String> collectionId;

  /// The unstructured data linked to this document. Content must be set if this document is under a `CONTENT_REQUIRED` data store.
  late final pulumi.Output<
    GoogleCloudDiscoveryengineV1betaDocumentContentResponse
  >
  content;
  late final pulumi.Output<String> dataStoreId;

  /// This field is OUTPUT_ONLY. It contains derived data that are not in the original input document.
  late final pulumi.Output<Map<String, String>> derivedStructData;

  /// Required. The ID to use for the Document, which will become the final component of the Document.name. If the caller does not have permission to create the Document, regardless of whether or not it exists, a `PERMISSION_DENIED` error is returned. This field must be unique among all Documents with the same parent. Otherwise, an `ALREADY_EXISTS` error is returned. This field must conform to [RFC-1034](https://tools.ietf.org/html/rfc1034) standard with a length limit of 63 characters. Otherwise, an `INVALID_ARGUMENT` error is returned.
  late final pulumi.Output<String> documentId;

  /// The JSON string representation of the document. It should conform to the registered Schema or an `INVALID_ARGUMENT` error is thrown.
  late final pulumi.Output<String> jsonData;
  late final pulumi.Output<String> location;

  /// Immutable. The full resource name of the document. Format: `projects/{project}/locations/{location}/collections/{collection}/dataStores/{data_store}/branches/{branch}/documents/{document_id}`. This field must be a UTF-8 encoded string with a length limit of 1024 characters.
  late final pulumi.Output<String> name;

  /// The identifier of the parent document. Currently supports at most two level document hierarchy. Id should conform to [RFC-1034](https://tools.ietf.org/html/rfc1034) standard with a length limit of 63 characters.
  late final pulumi.Output<String> parentDocumentId;
  late final pulumi.Output<String> project;

  /// The identifier of the schema located in the same data store.
  late final pulumi.Output<String> schemaId;

  /// The structured JSON data for the document. It should conform to the registered Schema or an `INVALID_ARGUMENT` error is thrown.
  late final pulumi.Output<Map<String, String>> structData;

  /// Creates a new [DocumentDiscoveryengineV1beta].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [DocumentDiscoveryengineV1beta]. {@macro pulumi_discoveryengine_v1beta_document_discoveryengine_v1beta_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  DocumentDiscoveryengineV1beta(
    String name, {
    DocumentDiscoveryengineV1betaArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'google-native:discoveryengine/v1beta:Document',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '0.32.0',
           replaceOnChanges: [
             'branchId',
             'collectionId',
             'dataStoreId',
             'documentId',
             'location',
             'project',
           ],
         ).merge(options),
       ) {
    branchId = registerOutput<String>('branchId');
    collectionId = registerOutput<String>('collectionId');
    content =
        registerOutput<GoogleCloudDiscoveryengineV1betaDocumentContentResponse>(
          'content',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudDiscoveryengineV1betaDocumentContentResponse.fromMap,
          ),
        );
    dataStoreId = registerOutput<String>('dataStoreId');
    derivedStructData = registerOutput<Map<String, String>>(
      'derivedStructData',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    documentId = registerOutput<String>('documentId');
    jsonData = registerOutput<String>('jsonData');
    location = registerOutput<String>('location');
    this.name = registerOutput<String>('name');
    parentDocumentId = registerOutput<String>('parentDocumentId');
    project = registerOutput<String>('project');
    schemaId = registerOutput<String>('schemaId');
    structData = registerOutput<Map<String, String>>(
      'structData',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }

  /// Creates a typed reference to an existing [DocumentDiscoveryengineV1beta] resource.
  DocumentDiscoveryengineV1beta.reference(String urn)
    : super(
        'google-native:discoveryengine/v1beta:Document',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    branchId = registerOutput<String>('branchId');
    collectionId = registerOutput<String>('collectionId');
    content =
        registerOutput<GoogleCloudDiscoveryengineV1betaDocumentContentResponse>(
          'content',
          decoder: (raw) => pulumi.decodeNullableObject(
            raw,
            GoogleCloudDiscoveryengineV1betaDocumentContentResponse.fromMap,
          ),
        );
    dataStoreId = registerOutput<String>('dataStoreId');
    derivedStructData = registerOutput<Map<String, String>>(
      'derivedStructData',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
    documentId = registerOutput<String>('documentId');
    jsonData = registerOutput<String>('jsonData');
    location = registerOutput<String>('location');
    name = registerOutput<String>('name');
    parentDocumentId = registerOutput<String>('parentDocumentId');
    project = registerOutput<String>('project');
    schemaId = registerOutput<String>('schemaId');
    structData = registerOutput<Map<String, String>>(
      'structData',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
