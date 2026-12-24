// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_keyvault_get_certificate_data_get_certificate_data_args_doc}
/// Arguments for getCertificateData.
/// {@endtemplate}
/// {@macro pulumi_keyvault_get_certificate_data_get_certificate_data_args_doc}
class const GetCertificateDataArgs({
  /// Specifies the ID of the Key Vault instance where the Secret resides, available on the `azure.keyvault.KeyVault` Data Source / Resource.
  required final pulumi.Input<String> keyVaultId,

  /// Specifies the name of the Key Vault Secret.
  required final pulumi.Input<String> name,

  /// Specifies the version of the certificate to look up.  (Defaults to latest)
  ///
  /// &gt; **Note:** The vault must be in the same subscription as the provider. If the vault is in another subscription, you must create an aliased provider for that subscription.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultId': keyVaultId,
      'name': name,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultId: pulumi.decodeInput(map['keyVaultId'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
