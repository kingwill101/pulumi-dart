// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FrontdoorSecretSecretCustomerCertificate({
  /// The ID of the Key Vault certificate resource to use. Changing this forces a new Front Door Secret to be created.
  ///
  /// &gt; **Note:** If you would like to use the **latest version** of the Key Vault Certificate use the Key Vault Certificates `versionlessId` attribute as the `keyVaultCertificateId` fields value(e.g. `keyVaultCertificateId = azurerm_key_vault_certificate.example.versionless_id`).
  required final pulumi.Input<String> keyVaultCertificateId,

  /// One or more `subject alternative names` contained within the key vault certificate.
  final pulumi.Input<List<String>?>? subjectAlternativeNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultCertificateId': keyVaultCertificateId,
      'subjectAlternativeNames': ?subjectAlternativeNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultCertificateId: pulumi.decodeInput(
        map['keyVaultCertificateId'],
        pulumi.decodeString,
      ),
      subjectAlternativeNames: pulumi.decodeOptionalInput(
        map['subjectAlternativeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
