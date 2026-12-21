// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class GetDbBackupsBackup {
  /// ARN of the backup.
  final pulumi.Input<String> arn;
  /// Time when the backup was created, in RFC3339 format.
  final pulumi.Input<String> createdAt;
  /// ID of the DB instance or DB cluster to list backups for. If omitted, all backups in the account and Region are returned.
  final pulumi.Input<String> dbResourceId;
  /// Deployment type of the resource that the backup was created from.
  final pulumi.Input<String> deploymentType;
  /// Engine type of the resource that the backup was created from.
  final pulumi.Input<String> engineType;
  /// Date after which the backup will be automatically deleted.
  final pulumi.Input<String> expiresAfter;
  /// ID of the backup.
  final pulumi.Input<String> id;
  /// AWS KMS key ARN used for encryption of the resource at the time of backup.
  final pulumi.Input<String> kmsKeyId;
  /// Customer-provided name of the backup.
  final pulumi.Input<String> name;
  /// Status of the backup.
  final pulumi.Input<String> status;
  /// Type of backup.
  final pulumi.Input<String> type;

  /// Creates a new [GetDbBackupsBackup].
  /// [arn] ARN of the backup.
  /// [createdAt] Time when the backup was created, in RFC3339 format.
  /// [dbResourceId] ID of the DB instance or DB cluster to list backups for. If omitted, all backups in the account and Region are returned.
  /// [deploymentType] Deployment type of the resource that the backup was created from.
  /// [engineType] Engine type of the resource that the backup was created from.
  /// [expiresAfter] Date after which the backup will be automatically deleted.
  /// [id] ID of the backup.
  /// [kmsKeyId] AWS KMS key ARN used for encryption of the resource at the time of backup.
  /// [name] Customer-provided name of the backup.
  /// [status] Status of the backup.
  /// [type] Type of backup.
  const GetDbBackupsBackup({
    required this.arn,
    required this.createdAt,
    required this.dbResourceId,
    required this.deploymentType,
    required this.engineType,
    required this.expiresAfter,
    required this.id,
    required this.kmsKeyId,
    required this.name,
    required this.status,
    required this.type,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'createdAt': createdAt,
      'dbResourceId': dbResourceId,
      'deploymentType': deploymentType,
      'engineType': engineType,
      'expiresAfter': expiresAfter,
      'id': id,
      'kmsKeyId': kmsKeyId,
      'name': name,
      'status': status,
      'type': type,
    };
  }

  factory GetDbBackupsBackup.fromMap(Map<String, dynamic> map) {
    return GetDbBackupsBackup(
      arn: pulumi.Input.fromValue(map['arn'] as String),
      createdAt: pulumi.Input.fromValue(map['createdAt'] as String),
      dbResourceId: pulumi.Input.fromValue(map['dbResourceId'] as String),
      deploymentType: pulumi.Input.fromValue(map['deploymentType'] as String),
      engineType: pulumi.Input.fromValue(map['engineType'] as String),
      expiresAfter: pulumi.Input.fromValue(map['expiresAfter'] as String),
      id: pulumi.Input.fromValue(map['id'] as String),
      kmsKeyId: pulumi.Input.fromValue(map['kmsKeyId'] as String),
      name: pulumi.Input.fromValue(map['name'] as String),
      status: pulumi.Input.fromValue(map['status'] as String),
      type: pulumi.Input.fromValue(map['type'] as String),
    );
  }
}
