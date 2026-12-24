// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegionInstanceTemplateDiskDiskEncryptionKey({
  /// The self link of the encryption key that is stored in Google Cloud KMS
  final pulumi.Input<String?>? kmsKeySelfLink,

  /// The service account being used for the
  /// encryption request for the given KMS key. If absent, the Compute Engine
  /// default service account is used.
  final pulumi.Input<String?>? kmsKeyServiceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsKeySelfLink': ?kmsKeySelfLink,
      'kmsKeyServiceAccount': ?kmsKeyServiceAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeySelfLink: pulumi.decodeOptionalInput(
        map['kmsKeySelfLink'],
        pulumi.decodeString,
      ),
      kmsKeyServiceAccount: pulumi.decodeOptionalInput(
        map['kmsKeyServiceAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
