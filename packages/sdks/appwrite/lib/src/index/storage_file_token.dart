import 'package:pulumi/pulumi.dart' as pulumi;

import 'storage_file_token_args.dart';
import 'storage_file_token_state.dart';

class StorageFileToken extends pulumi.CustomResource {
  /// When the token was last used, in ISO 8601 format. Appwrite updates it at most once a day. Empty until the token is first used.
  late final pulumi.Output<String> accessedAt;

  /// The ID of the bucket holding the file. Changing this forces a new resource to be created.
  late final pulumi.Output<String> bucketId;

  /// The token creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// When the token stops working, as an RFC 3339 timestamp such as `2030-01-01T00:00:00Z`. Appwrite refuses a time in the past. Omit for a token that never expires; removing it from a token that has one makes the token permanent. Updated in place.
  late final pulumi.Output<String?> expire;

  /// The ID of the file the token grants access to. Changing this forces a new resource to be created.
  late final pulumi.Output<String> fileId;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The token's secret, a JWT to pass as the `token` query parameter of the file's view, download or preview URL. It encodes the expiry, so it changes whenever `expire` does.
  late final pulumi.Output<String> secret;

  /// Creates a new [StorageFileToken].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [StorageFileToken]. {@macro pulumi_index_storage_file_token_storage_file_token_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  StorageFileToken(
    String name, {
    StorageFileTokenArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/storageFileToken:StorageFileToken',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.0',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
         additionalSecretOutputs: const ['secret'],
       ) {
    accessedAt = registerOutput<String>('accessedAt');
    bucketId = registerOutput<String>('bucketId');
    createdAt = registerOutput<String>('createdAt');
    expire = registerOutput<String?>('expire');
    fileId = registerOutput<String>('fileId');
    projectId = registerOutput<String>('projectId');
    secret = registerOutput<String>('secret', isSecret: true);
  }

  /// Gets an existing [StorageFileToken] resource's state with the given [name] and [id].
  static StorageFileToken get(
    String name,
    pulumi.Input<String> id, {
    StorageFileTokenState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return StorageFileToken._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  StorageFileToken._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/storageFileToken:StorageFileToken',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    accessedAt = registerOutput<String>('accessedAt');
    bucketId = registerOutput<String>('bucketId');
    createdAt = registerOutput<String>('createdAt');
    expire = registerOutput<String?>('expire');
    fileId = registerOutput<String>('fileId');
    projectId = registerOutput<String>('projectId');
    secret = registerOutput<String>('secret', isSecret: true);
  }

  /// Creates a typed reference to an existing [StorageFileToken] resource.
  StorageFileToken.reference(String urn)
    : super(
        'appwrite:index/storageFileToken:StorageFileToken',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const ['secret'],
        isResourceReference: true,
      ) {
    accessedAt = registerOutput<String>('accessedAt');
    bucketId = registerOutput<String>('bucketId');
    createdAt = registerOutput<String>('createdAt');
    expire = registerOutput<String?>('expire');
    fileId = registerOutput<String>('fileId');
    projectId = registerOutput<String>('projectId');
    secret = registerOutput<String>('secret', isSecret: true);
  }
}
