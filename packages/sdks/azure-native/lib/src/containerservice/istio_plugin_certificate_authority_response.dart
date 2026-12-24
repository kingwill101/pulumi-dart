// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Plugin certificates information for Service Mesh.
class const IstioPluginCertificateAuthorityResponse({
  /// Certificate chain object name in Azure Key Vault.
  final pulumi.Input<String?>? certChainObjectName,

  /// Intermediate certificate object name in Azure Key Vault.
  final pulumi.Input<String?>? certObjectName,

  /// Intermediate certificate private key object name in Azure Key Vault.
  final pulumi.Input<String?>? keyObjectName,

  /// The resource ID of the Key Vault.
  final pulumi.Input<String?>? keyVaultId,

  /// Root certificate object name in Azure Key Vault.
  final pulumi.Input<String?>? rootCertObjectName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certChainObjectName': ?certChainObjectName,
      'certObjectName': ?certObjectName,
      'keyObjectName': ?keyObjectName,
      'keyVaultId': ?keyVaultId,
      'rootCertObjectName': ?rootCertObjectName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certChainObjectName: pulumi.decodeOptionalInput(
        map['certChainObjectName'],
        pulumi.decodeString,
      ),
      certObjectName: pulumi.decodeOptionalInput(
        map['certObjectName'],
        pulumi.decodeString,
      ),
      keyObjectName: pulumi.decodeOptionalInput(
        map['keyObjectName'],
        pulumi.decodeString,
      ),
      keyVaultId: pulumi.decodeOptionalInput(
        map['keyVaultId'],
        pulumi.decodeString,
      ),
      rootCertObjectName: pulumi.decodeOptionalInput(
        map['rootCertObjectName'],
        pulumi.decodeString,
      ),
    );
  }
}
