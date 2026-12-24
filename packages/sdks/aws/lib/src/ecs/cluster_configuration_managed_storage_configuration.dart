// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterConfigurationManagedStorageConfiguration({
  /// KMS key ARN for the Fargate ephemeral storage.
  final pulumi.Input<String?>? fargateEphemeralStorageKmsKeyId,

  /// KMS key ARN to encrypt the managed storage.
  final pulumi.Input<String?>? kmsKeyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fargateEphemeralStorageKmsKeyId': ?fargateEphemeralStorageKmsKeyId,
      'kmsKeyId': ?kmsKeyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fargateEphemeralStorageKmsKeyId: pulumi.decodeOptionalInput(
        map['fargateEphemeralStorageKmsKeyId'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
    );
  }
}
