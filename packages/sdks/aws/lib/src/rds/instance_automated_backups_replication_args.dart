// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_rds_instance_automated_backups_replication_instance_automated_backups_replication_args_doc}
/// The set of arguments for InstanceAutomatedBackupsReplication.
/// {@endtemplate}
/// {@macro pulumi_rds_instance_automated_backups_replication_instance_automated_backups_replication_args_doc}
class const InstanceAutomatedBackupsReplicationArgs({
  /// AWS KMS key identifier for encryption of the replicated automated backups. The KMS key ID is the ARN for the KMS encryption key in the destination AWS Region, for example, `arn:aws:kms:us-east-1:123456789012:key/AKIAIOSFODNN7EXAMPLE`.
  final pulumi.Input<String?>? kmsKeyId,

  /// URL that contains a [Signature Version 4](https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html) signed request for the [`StartDBInstanceAutomatedBackupsReplication`](https://docs.aws.amazon.com/AmazonRDS/latest/APIReference/API_StartDBInstanceAutomatedBackupsReplication.html) action to be called in the AWS Region of the source DB instance.
  final pulumi.Input<String?>? preSignedUrl,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Retention period for the replicated automated backups, defaults to `7`.
  final pulumi.Input<int?>? retentionPeriod,

  /// ARN of the source DB instance for the replicated automated backups, for example, `arn:aws:rds:us-west-2:123456789012:db:mydatabase`.
  required final pulumi.Input<String> sourceDbInstanceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyId': ?kmsKeyId,
      'preSignedUrl': ?preSignedUrl,
      'region': ?region,
      'retentionPeriod': ?retentionPeriod,
      'sourceDbInstanceArn': sourceDbInstanceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      preSignedUrl: pulumi.decodeOptionalInput(
        map['preSignedUrl'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      retentionPeriod: pulumi.decodeOptionalInput(
        map['retentionPeriod'],
        pulumi.decodeInt,
      ),
      sourceDbInstanceArn: pulumi.decodeInput(
        map['sourceDbInstanceArn'],
        pulumi.decodeString,
      ),
    );
  }
}
