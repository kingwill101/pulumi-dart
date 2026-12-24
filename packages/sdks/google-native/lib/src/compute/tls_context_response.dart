// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tls_certificate_context_response.dart';
import 'tls_validation_context_response.dart';

/// [Deprecated] The TLS settings for the client or server. The TLS settings for the client or server.
class const TlsContextResponse({
  /// Defines the mechanism to obtain the client or server certificate.
  required final pulumi.Input<TlsCertificateContextResponse> certificateContext,

  /// Defines the mechanism to obtain the Certificate Authority certificate to validate the client/server certificate. If omitted, the proxy will not validate the server or client certificate.
  required final pulumi.Input<TlsValidationContextResponse> validationContext,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateContext':
          pulumi.Input.mapInputValue<
            TlsCertificateContextResponse,
            Map<String, dynamic>
          >(certificateContext, (value) => value.toMap()),
      'validationContext':
          pulumi.Input.mapInputValue<
            TlsValidationContextResponse,
            Map<String, dynamic>
          >(validationContext, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateContext: pulumi.decodeObjectInput(
        map['certificateContext'],
        TlsCertificateContextResponse.fromMap,
      ),
      validationContext: pulumi.decodeObjectInput(
        map['validationContext'],
        TlsValidationContextResponse.fromMap,
      ),
    );
  }
}
