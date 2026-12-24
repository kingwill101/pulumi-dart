// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBucketReplicationConfigurationRuleDestinationEncryptionConfiguration({
  /// ID (Key ARN or Alias ARN) of the customer managed AWS KMS key stored in KMS for the destination bucket.
  required final pulumi.Input<String> replicaKmsKeyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'replicaKmsKeyId': replicaKmsKeyId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      replicaKmsKeyId: pulumi.decodeInput(
        map['replicaKmsKeyId'],
        pulumi.decodeString,
      ),
    );
  }
}
