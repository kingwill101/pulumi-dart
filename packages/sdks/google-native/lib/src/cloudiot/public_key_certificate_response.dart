// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'x509_certificate_details_response.dart';

/// A public key certificate format and data.
class const PublicKeyCertificateResponse({
  /// The certificate data.
  required final pulumi.Input<String> certificate,

  /// The certificate format.
  required final pulumi.Input<String> format,

  /// [Output only] The certificate details. Used only for X.509 certificates.
  required final pulumi.Input<X509CertificateDetailsResponse> x509Details,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate': certificate,
      'format': format,
      'x509Details':
          pulumi.Input.mapInputValue<
            X509CertificateDetailsResponse,
            Map<String, dynamic>
          >(x509Details, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeInput(map['certificate'], pulumi.decodeString),
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      x509Details: pulumi.decodeObjectInput(
        map['x509Details'],
        X509CertificateDetailsResponse.fromMap,
      ),
    );
  }
}
