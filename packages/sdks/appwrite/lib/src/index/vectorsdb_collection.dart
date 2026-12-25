import 'package:pulumi/pulumi.dart' as pulumi;

import 'vectorsdb_collection_args.dart';
import 'vectorsdb_collection_state.dart';

class VectorsdbCollection extends pulumi.CustomResource {
  /// Not applicable to VectorsDB collections, which take no typed attribute definitions. Present only so both products share one state shape.
  late final pulumi.Output<String> attributes;

  /// The collection creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The database ID the collection belongs to. Changing this forces a new resource to be created.
  late final pulumi.Output<String> databaseId;

  /// The embedding dimension every vector in this collection must have. Required, and must match the model producing the embeddings.
  late final pulumi.Output<int> dimension;

  /// Whether document-level permissions are enforced in addition to collection-level ones.
  late final pulumi.Output<bool> documentSecurity;

  /// Whether the collection is enabled. When disabled it is inaccessible to users but still reachable with an API key. Defaults to true.
  late final pulumi.Output<bool> enabled;

  /// The collection name.
  late final pulumi.Output<String> name;

  /// The collection permissions, for example `read("any")` or `write("users")`.
  late final pulumi.Output<List<String>> permissions;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The collection last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// The collection ID. Must be unique within the database. Generated when omitted. Changing this forces a new resource to be created.
  late final pulumi.Output<String> vectorsdbCollectionId;

  /// Creates a new [VectorsdbCollection].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [VectorsdbCollection]. {@macro pulumi_index_vectorsdb_collection_vectorsdb_collection_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  VectorsdbCollection(
    String name, {
    VectorsdbCollectionArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/vectorsdbCollection:VectorsdbCollection',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.0',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    attributes = registerOutput<String>('attributes');
    createdAt = registerOutput<String>('createdAt');
    databaseId = registerOutput<String>('databaseId');
    dimension = registerOutput<int>('dimension');
    documentSecurity = registerOutput<bool>('documentSecurity');
    enabled = registerOutput<bool>('enabled');
    this.name = registerOutput<String>('name');
    permissions = registerOutput<List<String>>(
      'permissions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
    updatedAt = registerOutput<String>('updatedAt');
    vectorsdbCollectionId = registerOutput<String>('vectorsdbCollectionId');
  }

  /// Gets an existing [VectorsdbCollection] resource's state with the given [name] and [id].
  static VectorsdbCollection get(
    String name,
    pulumi.Input<String> id, {
    VectorsdbCollectionState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return VectorsdbCollection._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  VectorsdbCollection._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/vectorsdbCollection:VectorsdbCollection',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    attributes = registerOutput<String>('attributes');
    createdAt = registerOutput<String>('createdAt');
    databaseId = registerOutput<String>('databaseId');
    dimension = registerOutput<int>('dimension');
    documentSecurity = registerOutput<bool>('documentSecurity');
    enabled = registerOutput<bool>('enabled');
    this.name = registerOutput<String>('name');
    permissions = registerOutput<List<String>>(
      'permissions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
    updatedAt = registerOutput<String>('updatedAt');
    vectorsdbCollectionId = registerOutput<String>('vectorsdbCollectionId');
  }

  /// Creates a typed reference to an existing [VectorsdbCollection] resource.
  VectorsdbCollection.reference(String urn)
    : super(
        'appwrite:index/vectorsdbCollection:VectorsdbCollection',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    attributes = registerOutput<String>('attributes');
    createdAt = registerOutput<String>('createdAt');
    databaseId = registerOutput<String>('databaseId');
    dimension = registerOutput<int>('dimension');
    documentSecurity = registerOutput<bool>('documentSecurity');
    enabled = registerOutput<bool>('enabled');
    name = registerOutput<String>('name');
    permissions = registerOutput<List<String>>(
      'permissions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
    updatedAt = registerOutput<String>('updatedAt');
    vectorsdbCollectionId = registerOutput<String>('vectorsdbCollectionId');
  }
}
