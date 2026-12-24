// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defined a customer managed encryption key that will be used to encrypt Backup artifacts.
class const EncryptionKey({
  /// Optional. Google Cloud KMS encryption key. Format: `projects/*/locations/*/keyRings/*/cryptoKeys/*`
  final pulumi.Input<String?>? gcpKmsEncryptionKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'gcpKmsEncryptionKey': ?gcpKmsEncryptionKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gcpKmsEncryptionKey: pulumi.decodeOptionalInput(
        map['gcpKmsEncryptionKey'],
        pulumi.decodeString,
      ),
    );
  }
}
