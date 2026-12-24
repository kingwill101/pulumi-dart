// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCertificateOrderCertificate({
  /// The name of the App Service Certificate.
  required final pulumi.Input<String> certificateName,

  /// Key Vault resource Id.
  required final pulumi.Input<String> keyVaultId,

  /// Key Vault secret name.
  required final pulumi.Input<String> keyVaultSecretName,

  /// Status of the Key Vault secret.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateName': certificateName,
      'keyVaultId': keyVaultId,
      'keyVaultSecretName': keyVaultSecretName,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateName: pulumi.decodeInput(
        map['certificateName'],
        pulumi.decodeString,
      ),
      keyVaultId: pulumi.decodeInput(map['keyVaultId'], pulumi.decodeString),
      keyVaultSecretName: pulumi.decodeInput(
        map['keyVaultSecretName'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
