// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Key Vault container for a certificate that is purchased through Azure.
class const AppServiceCertificate({
  /// Key Vault resource Id.
  final pulumi.Input<String?>? keyVaultId,

  /// Key Vault secret name.
  final pulumi.Input<String?>? keyVaultSecretName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultId': ?keyVaultId,
      'keyVaultSecretName': ?keyVaultSecretName,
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
    );
  }
}
