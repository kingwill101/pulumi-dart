// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecretReplica({
  /// ARN, Key ID, or Alias of the AWS KMS key within the region secret is replicated to. If one is not specified, then Secrets Manager defaults to using the AWS account's default KMS key (`aws/secretsmanager`) in the region or creates one for use if non-existent.
  final pulumi.Input<String?>? kmsKeyId,

  /// Date that you last accessed the secret in the Region.
  final pulumi.Input<String?>? lastAccessedDate,

  /// Region for replicating the secret.
  required final pulumi.Input<String> region,

  /// Status can be `InProgress`, `Failed`, or `InSync`.
  final pulumi.Input<String?>? status,

  /// Message such as `Replication succeeded` or `Secret with this name already exists in this region`.
  final pulumi.Input<String?>? statusMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeyId': ?kmsKeyId,
      'lastAccessedDate': ?lastAccessedDate,
      'region': region,
      'status': ?status,
      'statusMessage': ?statusMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      lastAccessedDate: pulumi.decodeOptionalInput(
        map['lastAccessedDate'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeOptionalInput(
        map['statusMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
