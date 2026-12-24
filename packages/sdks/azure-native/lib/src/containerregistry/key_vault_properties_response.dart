// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KeyVaultPropertiesResponse({
  /// The client id of the identity which will be used to access key vault.
  final pulumi.Input<String?>? identity,

  /// Key vault uri to access the encryption key.
  final pulumi.Input<String?>? keyIdentifier,

  /// Auto key rotation status for a CMK enabled registry.
  required final pulumi.Input<bool> keyRotationEnabled,

  /// Timestamp of the last successful key rotation.
  required final pulumi.Input<String> lastKeyRotationTimestamp,

  /// The fully qualified key identifier that includes the version of the key that is actually used for encryption.
  required final pulumi.Input<String> versionedKeyIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity': ?identity,
      'keyIdentifier': ?keyIdentifier,
      'keyRotationEnabled': keyRotationEnabled,
      'lastKeyRotationTimestamp': lastKeyRotationTimestamp,
      'versionedKeyIdentifier': versionedKeyIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalInput(
        map['identity'],
        pulumi.decodeString,
      ),
      keyIdentifier: pulumi.decodeOptionalInput(
        map['keyIdentifier'],
        pulumi.decodeString,
      ),
      keyRotationEnabled: pulumi.decodeInput(
        map['keyRotationEnabled'],
        pulumi.decodeBool,
      ),
      lastKeyRotationTimestamp: pulumi.decodeInput(
        map['lastKeyRotationTimestamp'],
        pulumi.decodeString,
      ),
      versionedKeyIdentifier: pulumi.decodeInput(
        map['versionedKeyIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
