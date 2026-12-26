import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_file_args.dart';
import 'storage_file_state.dart';

class StorageFile extends pulumi.CustomResource {
  /// The bucket ID. Changing this forces a new resource to be created.
  late final pulumi.Output<String> bucketId;

  /// The file creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The local path to the file to upload. Changing this forces a new resource to be created.
  late final pulumi.Output<String> filePath;

  /// The file MIME type.
  late final pulumi.Output<String> mimeType;

  /// The file name.
  late final pulumi.Output<String> name;

  /// File permissions.
  late final pulumi.Output<List<String>> permissions;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The original file size in bytes.
  late final pulumi.Output<int> sizeOriginal;

  /// The file ID. Changing this forces a new resource to be created.
  late final pulumi.Output<String> storageFileId;

  /// The file last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [StorageFile].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [StorageFile]. {@macro pulumi_index_storage_file_storage_file_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  StorageFile(
    String name, {
    StorageFileArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/storageFile:StorageFile',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.2',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    bucketId = registerOutput<String>('bucketId');
    createdAt = registerOutput<String>('createdAt');
    filePath = registerOutput<String>('filePath');
    mimeType = registerOutput<String>('mimeType');
    this.name = registerOutput<String>('name');
    permissions = registerOutput<List<String>>(
      'permissions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
    sizeOriginal = registerOutput<int>('sizeOriginal');
    storageFileId = registerOutput<String>('storageFileId');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [StorageFile] resource's state with the given [name] and [id].
  static StorageFile get(
    String name,
    pulumi.Input<String> id, {
    StorageFileState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return StorageFile._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  StorageFile._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/storageFile:StorageFile',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    bucketId = registerOutput<String>('bucketId');
    createdAt = registerOutput<String>('createdAt');
    filePath = registerOutput<String>('filePath');
    mimeType = registerOutput<String>('mimeType');
    this.name = registerOutput<String>('name');
    permissions = registerOutput<List<String>>(
      'permissions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
    sizeOriginal = registerOutput<int>('sizeOriginal');
    storageFileId = registerOutput<String>('storageFileId');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [StorageFile] resource.
  StorageFile.reference(String urn)
    : super(
        'appwrite:index/storageFile:StorageFile',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    bucketId = registerOutput<String>('bucketId');
    createdAt = registerOutput<String>('createdAt');
    filePath = registerOutput<String>('filePath');
    mimeType = registerOutput<String>('mimeType');
    name = registerOutput<String>('name');
    permissions = registerOutput<List<String>>(
      'permissions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
    sizeOriginal = registerOutput<int>('sizeOriginal');
    storageFileId = registerOutput<String>('storageFileId');
    updatedAt = registerOutput<String>('updatedAt');
  }
}
