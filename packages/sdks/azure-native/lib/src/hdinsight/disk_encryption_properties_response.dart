// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The disk encryption properties
class DiskEncryptionPropertiesResponse {
  /// Algorithm identifier for encryption, default RSA-OAEP.
  final pulumi.Input<String?>? encryptionAlgorithm;

  /// Indicates whether or not resource disk encryption is enabled.
  final pulumi.Input<bool?>? encryptionAtHost;

  /// Key name that is used for enabling disk encryption.
  final pulumi.Input<String?>? keyName;

  /// Specific key version that is used for enabling disk encryption.
  final pulumi.Input<String?>? keyVersion;

  /// Resource ID of Managed Identity that is used to access the key vault.
  final pulumi.Input<String?>? msiResourceId;

  /// Base key vault URI where the customers key is located eg. https://myvault.vault.azure.net
  final pulumi.Input<String?>? vaultUri;

  /// Creates a new [DiskEncryptionPropertiesResponse].
  /// [encryptionAlgorithm] Algorithm identifier for encryption, default RSA-OAEP.
  /// [encryptionAtHost] Indicates whether or not resource disk encryption is enabled.
  /// [keyName] Key name that is used for enabling disk encryption.
  /// [keyVersion] Specific key version that is used for enabling disk encryption.
  /// [msiResourceId] Resource ID of Managed Identity that is used to access the key vault.
  /// [vaultUri] Base key vault URI where the customers key is located eg. https://myvault.vault.azure.net
  new({
    this.encryptionAlgorithm,
    pulumi.Input<bool?>? encryptionAtHost,
    this.keyName,
    this.keyVersion,
    this.msiResourceId,
    this.vaultUri,
  }) : encryptionAtHost = encryptionAtHost ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionAlgorithm': ?encryptionAlgorithm,
      'encryptionAtHost': ?encryptionAtHost,
      'keyName': ?keyName,
      'keyVersion': ?keyVersion,
      'msiResourceId': ?msiResourceId,
      'vaultUri': ?vaultUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionAlgorithm: pulumi.decodeOptionalInput(
        map['encryptionAlgorithm'],
        pulumi.decodeString,
      ),
      encryptionAtHost: pulumi.decodeOptionalInput(
        map['encryptionAtHost'],
        pulumi.decodeBool,
      ),
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
      keyVersion: pulumi.decodeOptionalInput(
        map['keyVersion'],
        pulumi.decodeString,
      ),
      msiResourceId: pulumi.decodeOptionalInput(
        map['msiResourceId'],
        pulumi.decodeString,
      ),
      vaultUri: pulumi.decodeOptionalInput(
        map['vaultUri'],
        pulumi.decodeString,
      ),
    );
  }
}
