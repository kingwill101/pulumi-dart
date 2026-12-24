// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceSecureLdap({
  /// The expiry time of the certificate.
  final pulumi.Input<String?>? certificateExpiry,

  /// The thumbprint of the certificate.
  final pulumi.Input<String?>? certificateThumbprint,

  /// Whether to enable secure LDAP for the managed domain. For more information, please see [official documentation on enabling LDAPS](https://docs.microsoft.com/azure/active-directory-domain-services/tutorial-configure-ldaps), paying particular attention to the section on network security to avoid unnecessarily exposing your service to Internet-borne bruteforce attacks.
  required final pulumi.Input<bool> enabled,

  /// Whether to enable external access to LDAPS over the Internet. Defaults to `false`.
  final pulumi.Input<bool?>? externalAccessEnabled,

  /// The certificate/private key to use for LDAPS, as a base64-encoded TripleDES-SHA1 encrypted PKCS#12 bundle (PFX file).
  required final pulumi.Input<String> pfxCertificate,

  /// The password to use for decrypting the PKCS#12 bundle (PFX file).
  required final pulumi.Input<String> pfxCertificatePassword,

  /// The public certificate.
  final pulumi.Input<String?>? publicCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateExpiry': ?certificateExpiry,
      'certificateThumbprint': ?certificateThumbprint,
      'enabled': enabled,
      'externalAccessEnabled': ?externalAccessEnabled,
      'pfxCertificate': pfxCertificate,
      'pfxCertificatePassword': pfxCertificatePassword,
      'publicCertificate': ?publicCertificate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateExpiry: pulumi.decodeOptionalInput(
        map['certificateExpiry'],
        pulumi.decodeString,
      ),
      certificateThumbprint: pulumi.decodeOptionalInput(
        map['certificateThumbprint'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      externalAccessEnabled: pulumi.decodeOptionalInput(
        map['externalAccessEnabled'],
        pulumi.decodeBool,
      ),
      pfxCertificate: pulumi.decodeInput(
        map['pfxCertificate'],
        pulumi.decodeString,
      ),
      pfxCertificatePassword: pulumi.decodeInput(
        map['pfxCertificatePassword'],
        pulumi.decodeString,
      ),
      publicCertificate: pulumi.decodeOptionalInput(
        map['publicCertificate'],
        pulumi.decodeString,
      ),
    );
  }
}
