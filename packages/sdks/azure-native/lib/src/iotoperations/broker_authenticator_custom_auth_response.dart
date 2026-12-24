// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'x509_manual_certificate_response.dart';

/// Custom Authentication properties
class const BrokerAuthenticatorCustomAuthResponse({
  /// X509 Custom Auth type details.
  required final pulumi.Input<X509ManualCertificateResponse> x509,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'x509':
          pulumi.Input.mapInputValue<
            X509ManualCertificateResponse,
            Map<String, dynamic>
          >(x509, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      x509: pulumi.decodeObjectInput(
        map['x509'],
        X509ManualCertificateResponse.fromMap,
      ),
    );
  }
}
