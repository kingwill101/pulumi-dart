// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Encryption configuration for a Cloud Spanner database.
class const EncryptionConfig({
  /// The Cloud KMS key to be used for encrypting and decrypting the database. Values are of the form `projects//locations//keyRings//cryptoKeys/`.
  final pulumi.Input<String?>? kmsKeyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'kmsKeyName': ?kmsKeyName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsKeyName: pulumi.decodeOptionalInput(
        map['kmsKeyName'],
        pulumi.decodeString,
      ),
    );
  }
}
