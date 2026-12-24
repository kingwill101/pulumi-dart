// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_encryption_info_encryption_in_transit.dart';

class const ClusterEncryptionInfo({
  /// KMS key short ID or ARN (it will always output an ARN) to use for encrypting your data at rest. If no key is specified, an AWS managed KMS ('aws/msk' managed service) key will be used for encrypting the data at rest.
  final pulumi.Input<String?>? encryptionAtRestKmsKeyArn,

  /// Configuration block to specify encryption in transit. See `encryptionInTransit` Block below.
  final pulumi.Input<ClusterEncryptionInfoEncryptionInTransit?>?
  encryptionInTransit,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionAtRestKmsKeyArn': ?encryptionAtRestKmsKeyArn,
      'encryptionInTransit':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterEncryptionInfoEncryptionInTransit,
            Map<String, dynamic>
          >(encryptionInTransit, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionAtRestKmsKeyArn: pulumi.decodeOptionalInput(
        map['encryptionAtRestKmsKeyArn'],
        pulumi.decodeString,
      ),
      encryptionInTransit: pulumi.decodeOptionalObjectInput(
        map['encryptionInTransit'],
        ClusterEncryptionInfoEncryptionInTransit.fromMap,
      ),
    );
  }
}
