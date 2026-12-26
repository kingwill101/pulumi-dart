import 'package:pulumi/pulumi.dart' as pulumi;

import 'postgresql_backup_storage_args.dart';
import 'postgresql_backup_storage_state.dart';

class PostgresqlBackupStorage extends pulumi.CustomResource {
  /// The access key used to authenticate against the bucket. Never returned by the API, so it is only ever what you configured.
  late final pulumi.Output<String> accessKey;

  /// The bucket or container name to write backups into.
  late final pulumi.Output<String> bucket;

  /// The dedicated database ID whose backups are redirected. Changing this forces a new resource to be created.
  late final pulumi.Output<String> databaseId;

  /// A custom endpoint, for S3-compatible storage that is not Amazon S3.
  late final pulumi.Output<String?> endpoint;

  /// The object key prefix to write backups under.
  late final pulumi.Output<String?> prefix;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The storage region.
  late final pulumi.Output<String?> region;

  /// The secret key used to authenticate against the bucket. Never returned by the API, so it is only ever what you configured.
  late final pulumi.Output<String> secretKey;

  /// The storage provider. One of `s3` (Amazon S3 or S3-compatible), `gcs` (Google Cloud Storage) or `azure` (Azure Blob Storage).
  late final pulumi.Output<String> storageProvider;

  /// Creates a new [PostgresqlBackupStorage].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [PostgresqlBackupStorage]. {@macro pulumi_index_postgresql_backup_storage_postgresql_backup_storage_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  PostgresqlBackupStorage(
    String name, {
    PostgresqlBackupStorageArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/postgresqlBackupStorage:PostgresqlBackupStorage',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.2',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
         additionalSecretOutputs: const ['accessKey', 'secretKey'],
       ) {
    accessKey = registerOutput<String>('accessKey', isSecret: true);
    bucket = registerOutput<String>('bucket');
    databaseId = registerOutput<String>('databaseId');
    endpoint = registerOutput<String?>('endpoint');
    prefix = registerOutput<String?>('prefix');
    projectId = registerOutput<String>('projectId');
    region = registerOutput<String?>('region');
    secretKey = registerOutput<String>('secretKey', isSecret: true);
    storageProvider = registerOutput<String>('storageProvider');
  }

  /// Gets an existing [PostgresqlBackupStorage] resource's state with the given [name] and [id].
  static PostgresqlBackupStorage get(
    String name,
    pulumi.Input<String> id, {
    PostgresqlBackupStorageState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return PostgresqlBackupStorage._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  PostgresqlBackupStorage._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/postgresqlBackupStorage:PostgresqlBackupStorage',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    accessKey = registerOutput<String>('accessKey', isSecret: true);
    bucket = registerOutput<String>('bucket');
    databaseId = registerOutput<String>('databaseId');
    endpoint = registerOutput<String?>('endpoint');
    prefix = registerOutput<String?>('prefix');
    projectId = registerOutput<String>('projectId');
    region = registerOutput<String?>('region');
    secretKey = registerOutput<String>('secretKey', isSecret: true);
    storageProvider = registerOutput<String>('storageProvider');
  }

  /// Creates a typed reference to an existing [PostgresqlBackupStorage] resource.
  PostgresqlBackupStorage.reference(String urn)
    : super(
        'appwrite:index/postgresqlBackupStorage:PostgresqlBackupStorage',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const ['accessKey', 'secretKey'],
        isResourceReference: true,
      ) {
    accessKey = registerOutput<String>('accessKey', isSecret: true);
    bucket = registerOutput<String>('bucket');
    databaseId = registerOutput<String>('databaseId');
    endpoint = registerOutput<String?>('endpoint');
    prefix = registerOutput<String?>('prefix');
    projectId = registerOutput<String>('projectId');
    region = registerOutput<String?>('region');
    secretKey = registerOutput<String>('secretKey', isSecret: true);
    storageProvider = registerOutput<String>('storageProvider');
  }
}
