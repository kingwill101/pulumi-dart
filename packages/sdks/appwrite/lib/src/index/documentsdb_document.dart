import 'package:pulumi/pulumi.dart' as pulumi;

import 'documentsdb_document_args.dart';
import 'documentsdb_document_state.dart';

class DocumentsdbDocument extends pulumi.CustomResource {
  /// The collection ID the document belongs to. Changing this forces a new resource to be created.
  late final pulumi.Output<String> collectionId;

  /// The document creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The document body as a JSON object string, for example `jsonencode({ title = "Hello" })`. Only the keys present here are tracked, so fields written by other clients do not show as drift.
  late final pulumi.Output<String> data;

  /// The database ID. Changing this forces a new resource to be created.
  late final pulumi.Output<String> databaseId;

  /// The document ID. Generated when omitted. Changing this forces a new resource to be created.
  late final pulumi.Output<String> documentsdbDocumentId;

  /// The document permissions. Only enforced when the collection has `documentSecurity` enabled.
  late final pulumi.Output<List<String>> permissions;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The document last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [DocumentsdbDocument].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [DocumentsdbDocument]. {@macro pulumi_index_documentsdb_document_documentsdb_document_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  DocumentsdbDocument(
    String name, {
    DocumentsdbDocumentArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/documentsdbDocument:DocumentsdbDocument',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.0',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    collectionId = registerOutput<String>('collectionId');
    createdAt = registerOutput<String>('createdAt');
    data = registerOutput<String>('data');
    databaseId = registerOutput<String>('databaseId');
    documentsdbDocumentId = registerOutput<String>('documentsdbDocumentId');
    permissions = registerOutput<List<String>>(
      'permissions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [DocumentsdbDocument] resource's state with the given [name] and [id].
  static DocumentsdbDocument get(
    String name,
    pulumi.Input<String> id, {
    DocumentsdbDocumentState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return DocumentsdbDocument._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  DocumentsdbDocument._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/documentsdbDocument:DocumentsdbDocument',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    collectionId = registerOutput<String>('collectionId');
    createdAt = registerOutput<String>('createdAt');
    data = registerOutput<String>('data');
    databaseId = registerOutput<String>('databaseId');
    documentsdbDocumentId = registerOutput<String>('documentsdbDocumentId');
    permissions = registerOutput<List<String>>(
      'permissions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [DocumentsdbDocument] resource.
  DocumentsdbDocument.reference(String urn)
    : super(
        'appwrite:index/documentsdbDocument:DocumentsdbDocument',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    collectionId = registerOutput<String>('collectionId');
    createdAt = registerOutput<String>('createdAt');
    data = registerOutput<String>('data');
    databaseId = registerOutput<String>('databaseId');
    documentsdbDocumentId = registerOutput<String>('documentsdbDocumentId');
    permissions = registerOutput<List<String>>(
      'permissions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
    updatedAt = registerOutput<String>('updatedAt');
  }
}
