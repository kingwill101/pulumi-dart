import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering PostgresqlBackupStorage resources.
class const PostgresqlBackupStorageState({
  /// The access key used to authenticate against the bucket. Never returned by the API, so it is only ever what you configured.
  final pulumi.Input<String?>? accessKey,

  /// The bucket or container name to write backups into.
  final pulumi.Input<String?>? bucket,

  /// The dedicated database ID whose backups are redirected. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? databaseId,

  /// A custom endpoint, for S3-compatible storage that is not Amazon S3.
  final pulumi.Input<String?>? endpoint,

  /// The object key prefix to write backups under.
  final pulumi.Input<String?>? prefix,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The storage region.
  final pulumi.Input<String?>? region,

  /// The secret key used to authenticate against the bucket. Never returned by the API, so it is only ever what you configured.
  final pulumi.Input<String?>? secretKey,

  /// The storage provider. One of `s3` (Amazon S3 or S3-compatible), `gcs` (Google Cloud Storage) or `azure` (Azure Blob Storage).
  final pulumi.Input<String?>? storageProvider,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKey': ?accessKey,
      'bucket': ?bucket,
      'databaseId': ?databaseId,
      'endpoint': ?endpoint,
      'prefix': ?prefix,
      'projectId': ?projectId,
      'region': ?region,
      'secretKey': ?secretKey,
      'storageProvider': ?storageProvider,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKey: pulumi.decodeOptionalInput(
        map['accessKey'],
        pulumi.decodeString,
      ),
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      databaseId: pulumi.decodeOptionalInput(
        map['databaseId'],
        pulumi.decodeString,
      ),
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
      secretKey: pulumi.decodeOptionalInput(
        map['secretKey'],
        pulumi.decodeString,
      ),
      storageProvider: pulumi.decodeOptionalInput(
        map['storageProvider'],
        pulumi.decodeString,
      ),
    );
  }
}
