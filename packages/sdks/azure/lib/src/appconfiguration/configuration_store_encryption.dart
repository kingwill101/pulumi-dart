// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigurationStoreEncryption({
  /// Specifies the client ID of the identity which will be used to access key vault.
  final pulumi.Input<String?>? identityClientId,

  /// Specifies the URI of the key vault key used to encrypt data.
  final pulumi.Input<String?>? keyVaultKeyIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityClientId': ?identityClientId,
      'keyVaultKeyIdentifier': ?keyVaultKeyIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityClientId: pulumi.decodeOptionalInput(
        map['identityClientId'],
        pulumi.decodeString,
      ),
      keyVaultKeyIdentifier: pulumi.decodeOptionalInput(
        map['keyVaultKeyIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
