// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of certificate imported from key vault.
class KeyVaultCertificateProperties {
  /// Indicates whether to automatically synchronize certificate from key vault or not.
  final pulumi.Input<dynamic>? autoSync;

  /// The certificate version of key vault.
  final pulumi.Input<String?>? certVersion;

  /// Optional. If set to true, it will not import private key from key vault.
  final pulumi.Input<bool?>? excludePrivateKey;

  /// The certificate name of key vault.
  final pulumi.Input<String> keyVaultCertName;

  /// The type of the certificate source.
  /// Expected value is 'KeyVaultCertificate'.
  final pulumi.Input<String> type;

  /// The vault uri of user key vault.
  final pulumi.Input<String> vaultUri;

  /// Creates a new [KeyVaultCertificateProperties].
  /// [autoSync] Indicates whether to automatically synchronize certificate from key vault or not.
  /// [certVersion] The certificate version of key vault.
  /// [excludePrivateKey] Optional. If set to true, it will not import private key from key vault.
  /// [keyVaultCertName] The certificate name of key vault.
  /// [type] The type of the certificate source.
  /// [vaultUri] The vault uri of user key vault.
  new({
    pulumi.Input<dynamic>? autoSync,
    this.certVersion,
    pulumi.Input<bool?>? excludePrivateKey,
    required this.keyVaultCertName,
    required this.type,
    required this.vaultUri,
  }) : autoSync = autoSync ?? pulumi.Input.fromValue('Disabled'),
       excludePrivateKey = excludePrivateKey ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoSync': ?autoSync,
      'certVersion': ?certVersion,
      'excludePrivateKey': ?excludePrivateKey,
      'keyVaultCertName': keyVaultCertName,
      'type': type,
      'vaultUri': vaultUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoSync: pulumi.decodeOptionalInput(map['autoSync'], (value) => value),
      certVersion: pulumi.decodeOptionalInput(
        map['certVersion'],
        pulumi.decodeString,
      ),
      excludePrivateKey: pulumi.decodeOptionalInput(
        map['excludePrivateKey'],
        pulumi.decodeBool,
      ),
      keyVaultCertName: pulumi.decodeInput(
        map['keyVaultCertName'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      vaultUri: pulumi.decodeInput(map['vaultUri'], pulumi.decodeString),
    );
  }
}
