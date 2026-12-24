// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Key Vault container for a certificate that is purchased through Azure.
class const AppServiceCertificateResponse({
  /// Key Vault resource Id.
  final pulumi.Input<String?>? keyVaultId,

  /// Key Vault secret name.
  final pulumi.Input<String?>? keyVaultSecretName,

  /// Status of the Key Vault secret.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultId': ?keyVaultId,
      'keyVaultSecretName': ?keyVaultSecretName,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultId: pulumi.decodeOptionalInput(
        map['keyVaultId'],
        pulumi.decodeString,
      ),
      keyVaultSecretName: pulumi.decodeOptionalInput(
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
