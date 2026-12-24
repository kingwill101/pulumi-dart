// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An Encryption Key
class const EncryptionKeyVaultPropertiesResponse({
  /// The auto-detected version of the key if versionType is auto-detected.
  required final pulumi.Input<String> autoDetectedKeyVersion,

  /// The name of the key.
  final pulumi.Input<String?>? keyName,

  /// The state of key provided
  required final pulumi.Input<String> keyState,

  /// The URL of the vault.
  final pulumi.Input<String?>? keyVaultUrl,

  /// The version of the key.
  final pulumi.Input<String?>? keyVersion,

  /// Property of the key if user provided or auto detected
  required final pulumi.Input<String> versionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDetectedKeyVersion': autoDetectedKeyVersion,
      'keyName': ?keyName,
      'keyState': keyState,
      'keyVaultUrl': ?keyVaultUrl,
      'keyVersion': ?keyVersion,
      'versionType': versionType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoDetectedKeyVersion: pulumi.decodeInput(
        map['autoDetectedKeyVersion'],
        pulumi.decodeString,
      ),
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
      keyState: pulumi.decodeInput(map['keyState'], pulumi.decodeString),
      keyVaultUrl: pulumi.decodeOptionalInput(
        map['keyVaultUrl'],
        pulumi.decodeString,
      ),
      keyVersion: pulumi.decodeOptionalInput(
        map['keyVersion'],
        pulumi.decodeString,
      ),
      versionType: pulumi.decodeInput(map['versionType'], pulumi.decodeString),
    );
  }
}
