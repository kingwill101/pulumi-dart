// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_keyvault_get_certificate_issuer_get_certificate_issuer_args_doc}
/// Arguments for getCertificateIssuer.
/// {@endtemplate}
/// {@macro pulumi_keyvault_get_certificate_issuer_get_certificate_issuer_args_doc}
class const GetCertificateIssuerArgs({
  /// The ID of the Key Vault in which to locate the Certificate Issuer.
  required final pulumi.Input<String> keyVaultId,

  /// The name of the Key Vault Certificate Issuer.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'keyVaultId': keyVaultId, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultId: pulumi.decodeInput(map['keyVaultId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
