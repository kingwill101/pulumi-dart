// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEnvironmentConfigEncryptionConfig({
  /// Optional. Customer-managed Encryption Key available through Google's Key Management Service. Cannot be updated.
  required final pulumi.Input<String> kmsKeyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kmsKeyName': kmsKeyName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyName: pulumi.decodeInput(map['kmsKeyName'], pulumi.decodeString),
    );
  }
}
