// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AutomaticClusterServiceMeshCertificateAuthority({
  /// The certificate chain object name in Azure Key Vault.
  required final pulumi.Input<String> certificateChainObjectName,

  /// The intermediate certificate object name in Azure Key Vault.
  required final pulumi.Input<String> certificateObjectName,

  /// The intermediate certificate private key object name in Azure Key Vault.
  ///
  /// &gt; **Note:** For more information on [Istio-based service mesh add-on with plug-in CA certificates and how to generate these certificates](https://learn.microsoft.com/en-us/azure/aks/istio-plugin-ca),
  required final pulumi.Input<String> keyObjectName,

  /// The resource ID of the Key Vault.
  required final pulumi.Input<String> keyVaultId,

  /// The root certificate object name in Azure Key Vault.
  required final pulumi.Input<String> rootCertificateObjectName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateChainObjectName': certificateChainObjectName,
      'certificateObjectName': certificateObjectName,
      'keyObjectName': keyObjectName,
      'keyVaultId': keyVaultId,
      'rootCertificateObjectName': rootCertificateObjectName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateChainObjectName: pulumi.decodeInput(
        map['certificateChainObjectName'],
        pulumi.decodeString,
      ),
      certificateObjectName: pulumi.decodeInput(
        map['certificateObjectName'],
        pulumi.decodeString,
      ),
      keyObjectName: pulumi.decodeInput(
        map['keyObjectName'],
        pulumi.decodeString,
      ),
      keyVaultId: pulumi.decodeInput(map['keyVaultId'], pulumi.decodeString),
      rootCertificateObjectName: pulumi.decodeInput(
        map['rootCertificateObjectName'],
        pulumi.decodeString,
      ),
    );
  }
}
