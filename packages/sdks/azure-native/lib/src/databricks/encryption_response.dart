// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The object that contains details of encryption used on the workspace.
class EncryptionResponse {
  /// The name of KeyVault key.
  final pulumi.Input<String?>? keyName;

  /// The encryption keySource (provider). Possible values (case-insensitive):  Default, Microsoft.Keyvault
  final pulumi.Input<String?>? keySource;

  /// The Uri of KeyVault.
  final pulumi.Input<String?>? keyVaultUri;

  /// The version of KeyVault key.
  final pulumi.Input<String?>? keyVersion;

  /// Creates a new [EncryptionResponse].
  /// [keyName] The name of KeyVault key.
  /// [keySource] The encryption keySource (provider). Possible values (case-insensitive):  Default, Microsoft.Keyvault
  /// [keyVaultUri] The Uri of KeyVault.
  /// [keyVersion] The version of KeyVault key.
  new({
    this.keyName,
    pulumi.Input<String?>? keySource,
    this.keyVaultUri,
    this.keyVersion,
  }) : keySource = keySource ?? pulumi.Input.fromValue('Default');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyName': ?keyName,
      'keySource': ?keySource,
      'keyVaultUri': ?keyVaultUri,
      'keyVersion': ?keyVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
      keySource: pulumi.decodeOptionalInput(
        map['keySource'],
        pulumi.decodeString,
      ),
      keyVaultUri: pulumi.decodeOptionalInput(
        map['keyVaultUri'],
        pulumi.decodeString,
      ),
      keyVersion: pulumi.decodeOptionalInput(
        map['keyVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
