import 'package:pulumi/pulumi.dart' as pulumi;

import 'documentsdb_collection_args.dart';
import 'documentsdb_collection_state.dart';

class DocumentsdbCollection extends pulumi.CustomResource {
  /// Typed attribute definitions as a JSON array string, for example `jsonencode([{ key = "slug", type = "string", size = 255, required = true }])`. Applied only when the collection is created. Changing this forces a new resource to be created. An index can only be built on a declared attribute, so declare here anything you intend to index. Not refreshed from the server, so drift on it is not detected.
  late final pulumi.Output<String?> attributes;

  /// The collection creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The database ID the collection belongs to. Changing this forces a new resource to be created.
  late final pulumi.Output<String> databaseId;

  /// Not applicable to DocumentsDB collections; always 0. Present only so both products share one state shape.
  late final pulumi.Output<int> dimension;

  /// Whether document-level permissions are enforced in addition to collection-level ones.
  late final pulumi.Output<bool> documentSecurity;

  /// The collection ID. Must be unique within the database. Generated when omitted. Changing this forces a new resource to be created.
  late final pulumi.Output<String> documentsdbCollectionId;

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

  /// Creates a new [DocumentsdbCollection].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [DocumentsdbCollection]. {@macro pulumi_index_documentsdb_collection_documentsdb_collection_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  DocumentsdbCollection(
    String name, {
    DocumentsdbCollectionArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/documentsdbCollection:DocumentsdbCollection',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.0',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    attributes = registerOutput<String?>('attributes');
    createdAt = registerOutput<String>('createdAt');
    databaseId = registerOutput<String>('databaseId');
    dimension = registerOutput<int>('dimension');
    documentSecurity = registerOutput<bool>('documentSecurity');
    documentsdbCollectionId = registerOutput<String>('documentsdbCollectionId');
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
  }

  /// Gets an existing [DocumentsdbCollection] resource's state with the given [name] and [id].
  static DocumentsdbCollection get(
    String name,
    pulumi.Input<String> id, {
    DocumentsdbCollectionState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return DocumentsdbCollection._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  DocumentsdbCollection._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/documentsdbCollection:DocumentsdbCollection',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    attributes = registerOutput<String?>('attributes');
    createdAt = registerOutput<String>('createdAt');
    databaseId = registerOutput<String>('databaseId');
    dimension = registerOutput<int>('dimension');
    documentSecurity = registerOutput<bool>('documentSecurity');
    documentsdbCollectionId = registerOutput<String>('documentsdbCollectionId');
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
  }

  /// Creates a typed reference to an existing [DocumentsdbCollection] resource.
  DocumentsdbCollection.reference(String urn)
    : super(
        'appwrite:index/documentsdbCollection:DocumentsdbCollection',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    attributes = registerOutput<String?>('attributes');
    createdAt = registerOutput<String>('createdAt');
    databaseId = registerOutput<String>('databaseId');
    dimension = registerOutput<int>('dimension');
    documentSecurity = registerOutput<bool>('documentSecurity');
    documentsdbCollectionId = registerOutput<String>('documentsdbCollectionId');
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
  }
}
