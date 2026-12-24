// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_gateway_spec_listener_tls_certificate.dart';
import 'virtual_gateway_spec_listener_tls_validation.dart';

class const VirtualGatewaySpecListenerTls({
  /// Listener's TLS certificate.
  required final pulumi.Input<VirtualGatewaySpecListenerTlsCertificate>
  certificate,

  /// Listener's TLS mode. Valid values: `DISABLED`, `PERMISSIVE`, `STRICT`.
  required final pulumi.Input<String> mode,

  /// Listener's TLS validation context.
  final pulumi.Input<VirtualGatewaySpecListenerTlsValidation?>? validation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificate':
          pulumi.Input.mapInputValue<
            VirtualGatewaySpecListenerTlsCertificate,
            Map<String, dynamic>
          >(certificate, (value) => value.toMap()),
      'mode': mode,
      'validation':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualGatewaySpecListenerTlsValidation,
            Map<String, dynamic>
          >(validation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificate: pulumi.decodeObjectInput(
        map['certificate'],
        VirtualGatewaySpecListenerTlsCertificate.fromMap,
      ),
      mode: pulumi.decodeInput(map['mode'], pulumi.decodeString),
      validation: pulumi.decodeOptionalObjectInput(
        map['validation'],
        VirtualGatewaySpecListenerTlsValidation.fromMap,
      ),
    );
  }
}
