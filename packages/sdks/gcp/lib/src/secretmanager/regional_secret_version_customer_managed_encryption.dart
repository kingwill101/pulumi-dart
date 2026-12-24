// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegionalSecretVersionCustomerManagedEncryption({
  /// (Output)
  /// The resource name of the Cloud KMS CryptoKey used to encrypt secret payloads.
  final pulumi.Input<String?>? kmsKeyVersionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kmsKeyVersionName': ?kmsKeyVersionName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyVersionName: pulumi.decodeOptionalInput(
        map['kmsKeyVersionName'],
        pulumi.decodeString,
      ),
    );
  }
}
