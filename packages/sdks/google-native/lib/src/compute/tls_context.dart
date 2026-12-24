// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tls_certificate_context.dart';
import 'tls_validation_context.dart';

/// [Deprecated] The TLS settings for the client or server. The TLS settings for the client or server.
class const TlsContext({
  /// Defines the mechanism to obtain the client or server certificate.
  final pulumi.Input<TlsCertificateContext?>? certificateContext,

  /// Defines the mechanism to obtain the Certificate Authority certificate to validate the client/server certificate. If omitted, the proxy will not validate the server or client certificate.
  final pulumi.Input<TlsValidationContext?>? validationContext,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateContext':
          ?pulumi.Input.mapOptionalInputValue<
            TlsCertificateContext,
            Map<String, dynamic>
          >(certificateContext, (value) => value.toMap()),
      'validationContext':
          ?pulumi.Input.mapOptionalInputValue<
            TlsValidationContext,
            Map<String, dynamic>
          >(validationContext, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateContext: pulumi.decodeOptionalObjectInput(
        map['certificateContext'],
        TlsCertificateContext.fromMap,
      ),
      validationContext: pulumi.decodeOptionalObjectInput(
        map['validationContext'],
        TlsValidationContext.fromMap,
      ),
    );
  }
}
