// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceCertificate({
  /// The password for the certificate.
  final pulumi.Input<String?>? certificatePassword,

  /// The Base64 Encoded PFX or Base64 Encoded X.509 Certificate.
  required final pulumi.Input<String> encodedCertificate,

  /// The expiration date of the certificate in RFC3339 format: `2000-01-02T03:04:05Z`.
  final pulumi.Input<String?>? expiry,

  /// The name of the Certificate Store where this certificate should be stored. Possible values are `CertificateAuthority` and `Root`.
  required final pulumi.Input<String> storeName,

  /// The subject of the certificate.
  final pulumi.Input<String?>? subject,

  /// The thumbprint of the certificate.
  final pulumi.Input<String?>? thumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificatePassword': ?certificatePassword,
      'encodedCertificate': encodedCertificate,
      'expiry': ?expiry,
      'storeName': storeName,
      'subject': ?subject,
      'thumbprint': ?thumbprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificatePassword: pulumi.decodeOptionalInput(
        map['certificatePassword'],
        pulumi.decodeString,
      ),
      encodedCertificate: pulumi.decodeInput(
        map['encodedCertificate'],
        pulumi.decodeString,
      ),
      expiry: pulumi.decodeOptionalInput(map['expiry'], pulumi.decodeString),
      storeName: pulumi.decodeInput(map['storeName'], pulumi.decodeString),
      subject: pulumi.decodeOptionalInput(map['subject'], pulumi.decodeString),
      thumbprint: pulumi.decodeOptionalInput(
        map['thumbprint'],
        pulumi.decodeString,
      ),
    );
  }
}
