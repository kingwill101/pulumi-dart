import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_bucket_args.dart';
import 'storage_bucket_state.dart';

class StorageBucket extends pulumi.CustomResource {
  /// List of allowed file extensions. An empty list allows all extensions.
  late final pulumi.Output<List<String>> allowedFileExtensions;

  /// Whether virus scanning is enabled. Defaults to true.
  late final pulumi.Output<bool> antivirus;

  /// Compression algorithm: none, gzip, or zstd. Defaults to none.
  late final pulumi.Output<String> compression;

  /// The bucket creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// Whether the bucket is enabled. Defaults to true.
  late final pulumi.Output<bool> enabled;

  /// Whether bucket encryption is enabled. Defaults to true.
  late final pulumi.Output<bool> encryption;

  /// Whether file-level security is enabled. When enabled, users can access files for which they have been granted permissions. Defaults to false.
  late final pulumi.Output<bool> fileSecurity;

  /// Maximum file size in bytes.
  late final pulumi.Output<int> maximumFileSize;

  /// The bucket name.
  late final pulumi.Output<String> name;

  /// Bucket-level permissions.
  late final pulumi.Output<List<String>> permissions;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The bucket ID. Must be unique within the project. Changing this forces a new resource to be created.
  late final pulumi.Output<String> storageBucketId;

  /// Whether image transformations are enabled. Defaults to false.
  late final pulumi.Output<bool> transformations_;

  /// The bucket last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [StorageBucket].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [StorageBucket]. {@macro pulumi_index_storage_bucket_storage_bucket_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  StorageBucket(
    String name, {
    StorageBucketArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/storageBucket:StorageBucket',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.0',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
       ) {
    allowedFileExtensions = registerOutput<List<String>>(
      'allowedFileExtensions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    antivirus = registerOutput<bool>('antivirus');
    compression = registerOutput<String>('compression');
    createdAt = registerOutput<String>('createdAt');
    enabled = registerOutput<bool>('enabled');
    encryption = registerOutput<bool>('encryption');
    fileSecurity = registerOutput<bool>('fileSecurity');
    maximumFileSize = registerOutput<int>('maximumFileSize');
    this.name = registerOutput<String>('name');
    permissions = registerOutput<List<String>>(
      'permissions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
    storageBucketId = registerOutput<String>('storageBucketId');
    transformations_ = registerOutput<bool>('transformations');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [StorageBucket] resource's state with the given [name] and [id].
  static StorageBucket get(
    String name,
    pulumi.Input<String> id, {
    StorageBucketState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return StorageBucket._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  StorageBucket._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/storageBucket:StorageBucket',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    allowedFileExtensions = registerOutput<List<String>>(
      'allowedFileExtensions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    antivirus = registerOutput<bool>('antivirus');
    compression = registerOutput<String>('compression');
    createdAt = registerOutput<String>('createdAt');
    enabled = registerOutput<bool>('enabled');
    encryption = registerOutput<bool>('encryption');
    fileSecurity = registerOutput<bool>('fileSecurity');
    maximumFileSize = registerOutput<int>('maximumFileSize');
    this.name = registerOutput<String>('name');
    permissions = registerOutput<List<String>>(
      'permissions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
    storageBucketId = registerOutput<String>('storageBucketId');
    transformations_ = registerOutput<bool>('transformations');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [StorageBucket] resource.
  StorageBucket.reference(String urn)
    : super(
        'appwrite:index/storageBucket:StorageBucket',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    allowedFileExtensions = registerOutput<List<String>>(
      'allowedFileExtensions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    antivirus = registerOutput<bool>('antivirus');
    compression = registerOutput<String>('compression');
    createdAt = registerOutput<String>('createdAt');
    enabled = registerOutput<bool>('enabled');
    encryption = registerOutput<bool>('encryption');
    fileSecurity = registerOutput<bool>('fileSecurity');
    maximumFileSize = registerOutput<int>('maximumFileSize');
    name = registerOutput<String>('name');
    permissions = registerOutput<List<String>>(
      'permissions',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    projectId = registerOutput<String>('projectId');
    storageBucketId = registerOutput<String>('storageBucketId');
    transformations_ = registerOutput<bool>('transformations');
    updatedAt = registerOutput<String>('updatedAt');
  }
}
