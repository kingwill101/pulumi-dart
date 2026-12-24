// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceHostnameConfigurationDeveloperPortal({
  /// The Hostname used for the SCM URL.
  required final pulumi.Input<String> hostName,

  /// The ID of the Key Vault Secret which contains the SSL Certificate.
  required final pulumi.Input<String> keyVaultCertificateId,
  required final pulumi.Input<String> keyVaultId,

  /// Is Client Certificate Negotiation enabled?
  required final pulumi.Input<bool> negotiateClientCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hostName': hostName,
      'keyVaultCertificateId': keyVaultCertificateId,
      'keyVaultId': keyVaultId,
      'negotiateClientCertificate': negotiateClientCertificate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hostName: pulumi.decodeInput(map['hostName'], pulumi.decodeString),
      keyVaultCertificateId: pulumi.decodeInput(
        map['keyVaultCertificateId'],
        pulumi.decodeString,
      ),
      keyVaultId: pulumi.decodeInput(map['keyVaultId'], pulumi.decodeString),
      negotiateClientCertificate: pulumi.decodeInput(
        map['negotiateClientCertificate'],
        pulumi.decodeBool,
      ),
    );
  }
}
