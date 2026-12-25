import 'package:pulumi/pulumi.dart' as pulumi;

import 'documentsdb_index_args.dart';
import 'documentsdb_index_state.dart';

class DocumentsdbIndex extends pulumi.CustomResource {
  /// The document attributes to index, in order. Changing this forces a new resource to be created.
  late final pulumi.Output<List<String>> attributes;

  /// The collection ID the index is created on. Changing this forces a new resource to be created.
  late final pulumi.Output<String> collectionId;

  /// The index creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The database ID. Changing this forces a new resource to be created.
  late final pulumi.Output<String> databaseId;

  /// The error reported when the index failed to build.
  late final pulumi.Output<String> error;

  /// The index key, unique within the collection. Changing this forces a new resource to be created.
  late final pulumi.Output<String> key;

  /// The indexed prefix length per attribute. Positional, matching `attributes`. Changing this forces a new resource to be created.
  late final pulumi.Output<List<int>> lengths;

  /// The sort order per attribute, `ASC` or `DESC`. Positional, matching `attributes`. Changing this forces a new resource to be created.
  late final pulumi.Output<List<String>> orders;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The index status: `available`, `processing`, `deleting`, `stuck` or `failed`.
  late final pulumi.Output<String> status;

  /// The index type, for example `key`, `unique` or `fulltext`. The accepted values depend on the product and the attribute being indexed. Changing this forces a new resource to be created.
  late final pulumi.Output<String> type;

  /// The index last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [DocumentsdbIndex].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [DocumentsdbIndex]. {@macro pulumi_index_documentsdb_index_documentsdb_index_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  DocumentsdbIndex(
    String name, {
    DocumentsdbIndexArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/documentsdbIndex:DocumentsdbIndex',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.0',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    attributes = registerOutput<List<String>>(
      'attributes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    collectionId = registerOutput<String>('collectionId');
    createdAt = registerOutput<String>('createdAt');
    databaseId = registerOutput<String>('databaseId');
    error = registerOutput<String>('error');
    key = registerOutput<String>('key');
    lengths = registerOutput<List<int>>(
      'lengths',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
    orders = registerOutput<List<String>>(
      'orders',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
    status = registerOutput<String>('status');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [DocumentsdbIndex] resource's state with the given [name] and [id].
  static DocumentsdbIndex get(
    String name,
    pulumi.Input<String> id, {
    DocumentsdbIndexState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return DocumentsdbIndex._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  DocumentsdbIndex._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/documentsdbIndex:DocumentsdbIndex',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    attributes = registerOutput<List<String>>(
      'attributes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    collectionId = registerOutput<String>('collectionId');
    createdAt = registerOutput<String>('createdAt');
    databaseId = registerOutput<String>('databaseId');
    error = registerOutput<String>('error');
    key = registerOutput<String>('key');
    lengths = registerOutput<List<int>>(
      'lengths',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
    orders = registerOutput<List<String>>(
      'orders',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
    status = registerOutput<String>('status');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [DocumentsdbIndex] resource.
  DocumentsdbIndex.reference(String urn)
    : super(
        'appwrite:index/documentsdbIndex:DocumentsdbIndex',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    attributes = registerOutput<List<String>>(
      'attributes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    collectionId = registerOutput<String>('collectionId');
    createdAt = registerOutput<String>('createdAt');
    databaseId = registerOutput<String>('databaseId');
    error = registerOutput<String>('error');
    key = registerOutput<String>('key');
    lengths = registerOutput<List<int>>(
      'lengths',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
    orders = registerOutput<List<String>>(
      'orders',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
    status = registerOutput<String>('status');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }
}
