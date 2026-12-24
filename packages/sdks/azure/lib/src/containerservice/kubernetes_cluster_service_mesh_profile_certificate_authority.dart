// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const KubernetesClusterServiceMeshProfileCertificateAuthority({
  /// The certificate chain object name in Azure Key Vault.
  required final pulumi.Input<String> certChainObjectName,

  /// The intermediate certificate object name in Azure Key Vault.
  required final pulumi.Input<String> certObjectName,

  /// The intermediate certificate private key object name in Azure Key Vault.
  ///
  /// &gt; **Note:** For more information on [Istio-based service mesh add-on with plug-in CA certificates and how to generate these certificates](https://learn.microsoft.com/en-us/azure/aks/istio-plugin-ca),
  required final pulumi.Input<String> keyObjectName,

  /// The resource ID of the Key Vault.
  required final pulumi.Input<String> keyVaultId,

  /// The root certificate object name in Azure Key Vault.
  required final pulumi.Input<String> rootCertObjectName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certChainObjectName': certChainObjectName,
      'certObjectName': certObjectName,
      'keyObjectName': keyObjectName,
      'keyVaultId': keyVaultId,
      'rootCertObjectName': rootCertObjectName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certChainObjectName: pulumi.decodeInput(
        map['certChainObjectName'],
        pulumi.decodeString,
      ),
      certObjectName: pulumi.decodeInput(
        map['certObjectName'],
        pulumi.decodeString,
      ),
      keyObjectName: pulumi.decodeInput(
        map['keyObjectName'],
        pulumi.decodeString,
      ),
      keyVaultId: pulumi.decodeInput(map['keyVaultId'], pulumi.decodeString),
      rootCertObjectName: pulumi.decodeInput(
        map['rootCertObjectName'],
        pulumi.decodeString,
      ),
    );
  }
}
