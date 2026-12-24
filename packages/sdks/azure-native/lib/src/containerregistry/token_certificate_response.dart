// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of a certificate used for authenticating a token.
class const TokenCertificateResponse({
  /// Base 64 encoded string of the public certificate1 in PEM format that will be used for authenticating the token.
  final pulumi.Input<String?>? encodedPemCertificate,

  /// The expiry datetime of the certificate.
  final pulumi.Input<String?>? expiry,
  final pulumi.Input<String?>? name,

  /// The thumbprint of the certificate.
  final pulumi.Input<String?>? thumbprint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encodedPemCertificate': ?encodedPemCertificate,
      'expiry': ?expiry,
      'name': ?name,
      'thumbprint': ?thumbprint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encodedPemCertificate: pulumi.decodeOptionalInput(
        map['encodedPemCertificate'],
        pulumi.decodeString,
      ),
      expiry: pulumi.decodeOptionalInput(map['expiry'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      thumbprint: pulumi.decodeOptionalInput(
        map['thumbprint'],
        pulumi.decodeString,
      ),
    );
  }
}
