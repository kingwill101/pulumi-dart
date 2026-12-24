// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tls_certificate_properties_response.dart';

/// The TLS properties of the connected registry login server.
class const TlsPropertiesResponse({
  /// The certificate used to configure HTTPS for the login server.
  required final pulumi.Input<TlsCertificatePropertiesResponse> certificate,

  /// Indicates whether HTTPS is enabled for the login server.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate':
          pulumi.Input.mapInputValue<
            TlsCertificatePropertiesResponse,
            Map<String, dynamic>
          >(certificate, (value) => value.toMap()),
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeObjectInput(
        map['certificate'],
        TlsCertificatePropertiesResponse.fromMap,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
