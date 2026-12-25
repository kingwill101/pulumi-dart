import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_postgresql_backup_storage_postgresql_backup_storage_args_doc}
/// The set of arguments for PostgresqlBackupStorage.
/// {@endtemplate}
/// {@macro pulumi_index_postgresql_backup_storage_postgresql_backup_storage_args_doc}
class const PostgresqlBackupStorageArgs({
  /// The access key used to authenticate against the bucket. Never returned by the API, so it is only ever what you configured.
  required final pulumi.Input<String> accessKey,

  /// The bucket or container name to write backups into.
  required final pulumi.Input<String> bucket,

  /// The dedicated database ID whose backups are redirected. Changing this forces a new resource to be created.
  required final pulumi.Input<String> databaseId,

  /// A custom endpoint, for S3-compatible storage that is not Amazon S3.
  final pulumi.Input<String?>? endpoint,

  /// The object key prefix to write backups under.
  final pulumi.Input<String?>? prefix,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The storage region.
  final pulumi.Input<String?>? region,

  /// The secret key used to authenticate against the bucket. Never returned by the API, so it is only ever what you configured.
  required final pulumi.Input<String> secretKey,

  /// The storage provider. One of `s3` (Amazon S3 or S3-compatible), `gcs` (Google Cloud Storage) or `azure` (Azure Blob Storage).
  required final pulumi.Input<String> storageProvider,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKey': accessKey,
      'bucket': bucket,
      'databaseId': databaseId,
      'endpoint': ?endpoint,
      'prefix': ?prefix,
      'projectId': ?projectId,
      'region': ?region,
      'secretKey': secretKey,
      'storageProvider': storageProvider,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKey: pulumi.decodeInput(map['accessKey'], pulumi.decodeString),
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      databaseId: pulumi.decodeInput(map['databaseId'], pulumi.decodeString),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      secretKey: pulumi.decodeInput(map['secretKey'], pulumi.decodeString),
      storageProvider: pulumi.decodeInput(
        map['storageProvider'],
        pulumi.decodeString,
      ),
    );
  }
}
