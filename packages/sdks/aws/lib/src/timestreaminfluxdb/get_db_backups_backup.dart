// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDbBackupsBackup({
  /// ARN of the backup.
  required final pulumi.Input<String> arn,

  /// Time when the backup was created, in RFC3339 format.
  required final pulumi.Input<String> createdAt,

  /// ID of the DB instance or DB cluster to list backups for. If omitted, all backups in the account and Region are returned.
  required final pulumi.Input<String> dbResourceId,

  /// Deployment type of the resource that the backup was created from.
  required final pulumi.Input<String> deploymentType,

  /// Engine type of the resource that the backup was created from.
  required final pulumi.Input<String> engineType,

  /// Date after which the backup will be automatically deleted.
  required final pulumi.Input<String> expiresAfter,

  /// ID of the backup.
  required final pulumi.Input<String> id,

  /// AWS KMS key ARN used for encryption of the resource at the time of backup.
  required final pulumi.Input<String> kmsKeyId,

  /// Customer-provided name of the backup.
  required final pulumi.Input<String> name,

  /// Status of the backup.
  required final pulumi.Input<String> status,

  /// Type of backup.
  required final pulumi.Input<String> type,
}) {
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

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      dbResourceId: pulumi.decodeInput(
        map['dbResourceId'],
        pulumi.decodeString,
      ),
      deploymentType: pulumi.decodeInput(
        map['deploymentType'],
        pulumi.decodeString,
      ),
      engineType: pulumi.decodeInput(map['engineType'], pulumi.decodeString),
      expiresAfter: pulumi.decodeInput(
        map['expiresAfter'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      kmsKeyId: pulumi.decodeInput(map['kmsKeyId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
