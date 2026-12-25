import 'package:pulumi/pulumi.dart' as pulumi;

import 'vectorsdb_document_args.dart';
import 'vectorsdb_document_state.dart';

class VectorsdbDocument extends pulumi.CustomResource {
  /// The collection ID the document belongs to. Changing this forces a new resource to be created.
  late final pulumi.Output<String> collectionId;

  /// The document creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The document body as a JSON object string, for example `jsonencode({ title = "Hello" })`. A VectorsDB document carries its embedding, which must have exactly the collection's `dimension` values. Only the keys present here are tracked, so fields written by other clients do not show as drift.
  late final pulumi.Output<String> data;

  /// The database ID. Changing this forces a new resource to be created.
  late final pulumi.Output<String> databaseId;

  /// The document permissions. Only enforced when the collection has `documentSecurity` enabled.
  late final pulumi.Output<List<String>> permissions;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The document last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// The document ID. Generated when omitted. Changing this forces a new resource to be created.
  late final pulumi.Output<String> vectorsdbDocumentId;

  /// Creates a new [VectorsdbDocument].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [VectorsdbDocument]. {@macro pulumi_index_vectorsdb_document_vectorsdb_document_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  VectorsdbDocument(
    String name, {
    VectorsdbDocumentArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/vectorsdbDocument:VectorsdbDocument',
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
    permissions = registerOutput<List<String>>(
      'permissions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
    updatedAt = registerOutput<String>('updatedAt');
    vectorsdbDocumentId = registerOutput<String>('vectorsdbDocumentId');
  }

  /// Gets an existing [VectorsdbDocument] resource's state with the given [name] and [id].
  static VectorsdbDocument get(
    String name,
    pulumi.Input<String> id, {
    VectorsdbDocumentState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return VectorsdbDocument._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  VectorsdbDocument._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/vectorsdbDocument:VectorsdbDocument',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    collectionId = registerOutput<String>('collectionId');
    createdAt = registerOutput<String>('createdAt');
    data = registerOutput<String>('data');
    databaseId = registerOutput<String>('databaseId');
    permissions = registerOutput<List<String>>(
      'permissions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
    updatedAt = registerOutput<String>('updatedAt');
    vectorsdbDocumentId = registerOutput<String>('vectorsdbDocumentId');
  }

  /// Creates a typed reference to an existing [VectorsdbDocument] resource.
  VectorsdbDocument.reference(String urn)
    : super(
        'appwrite:index/vectorsdbDocument:VectorsdbDocument',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    collectionId = registerOutput<String>('collectionId');
    createdAt = registerOutput<String>('createdAt');
    data = registerOutput<String>('data');
    databaseId = registerOutput<String>('databaseId');
    permissions = registerOutput<List<String>>(
      'permissions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
    updatedAt = registerOutput<String>('updatedAt');
    vectorsdbDocumentId = registerOutput<String>('vectorsdbDocumentId');
  }
}
