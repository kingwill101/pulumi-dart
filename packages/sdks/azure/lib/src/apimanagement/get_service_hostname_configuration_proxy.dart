// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceHostnameConfigurationProxy({
  /// Is this the default SSL Binding?
  required final pulumi.Input<bool> defaultSslBinding,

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
      'defaultSslBinding': defaultSslBinding,
      'hostName': hostName,
      'keyVaultCertificateId': keyVaultCertificateId,
      'keyVaultId': keyVaultId,
      'negotiateClientCertificate': negotiateClientCertificate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultSslBinding: pulumi.decodeInput(
        map['defaultSslBinding'],
        pulumi.decodeBool,
      ),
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
