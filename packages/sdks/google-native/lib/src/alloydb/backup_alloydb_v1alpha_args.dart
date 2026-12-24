// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_type_alloydb_v1alpha.dart';
import 'encryption_config_alloydb_v1alpha.dart';

/// {@template pulumi_alloydb_v1alpha_backup_alloydb_v1alpha_args_doc}
/// The set of arguments for Backup.
/// {@endtemplate}
/// {@macro pulumi_alloydb_v1alpha_backup_alloydb_v1alpha_args_doc}
class const BackupAlloydbV1alphaArgs({
  /// Annotations to allow client tools to store small amount of arbitrary data. This is distinct from labels. https://google.aip.dev/128
  final pulumi.Input<Map<String, String>?>? annotations,

  /// Required. ID of the requesting object.
  required final pulumi.Input<String> backupId,

  /// The full resource name of the backup source cluster (e.g., projects/{project}/locations/{region}/clusters/{cluster_id}).
  required final pulumi.Input<String> clusterName,

  /// User-provided description of the backup.
  final pulumi.Input<String?>? description,

  /// User-settable and human-readable display name for the Backup.
  final pulumi.Input<String?>? displayName,

  /// Optional. The encryption config can be specified to encrypt the backup with a customer-managed encryption key (CMEK). When this field is not specified, the backup will then use default encryption scheme to protect the user data.
  final pulumi.Input<EncryptionConfigAlloydbV1alpha?>? encryptionConfig,

  /// For Resource freshness validation (https://google.aip.dev/154)
  final pulumi.Input<String?>? etag,

  /// Labels as key value pairs
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,
  final pulumi.Input<String?>? project,

  /// Optional. An optional request ID to identify requests. Specify a unique request ID so that if you must retry your request, the server will know to ignore the request if it has already been completed. The server will guarantee that for at least 60 minutes since the first request. For example, consider a situation where you make an initial request and the request times out. If you make the request again with the same request ID, the server can check if original operation with the same request ID was received, and if so, will ignore the second request. This prevents clients from accidentally creating duplicate commitments. The request ID must be a valid UUID with the exception that zero UUID is not supported (00000000-0000-0000-0000-000000000000).
  final pulumi.Input<String?>? requestId,

  /// The backup type, which suggests the trigger for the backup.
  final pulumi.Input<BackupTypeAlloydbV1alpha?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'backupId': backupId,
      'clusterName': clusterName,
      'description': ?description,
      'displayName': ?displayName,
      'encryptionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            EncryptionConfigAlloydbV1alpha,
            Map<String, dynamic>
          >(encryptionConfig, (value) => value.toMap()),
      'etag': ?etag,
      'labels': ?labels,
      'location': ?location,
      'project': ?project,
      'requestId': ?requestId,
      'type':
          ?pulumi.Input.mapOptionalInputValue<BackupTypeAlloydbV1alpha, String>(
            type,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      backupId: pulumi.decodeInput(map['backupId'], pulumi.decodeString),
      clusterName: pulumi.decodeInput(map['clusterName'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      encryptionConfig: pulumi.decodeOptionalObjectInput(
        map['encryptionConfig'],
        EncryptionConfigAlloydbV1alpha.fromMap,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        BackupTypeAlloydbV1alpha.fromValue,
      ),
    );
  }
}
