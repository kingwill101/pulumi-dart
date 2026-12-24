// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Tls properties
class TlsProperties {
  /// Mode for TLS.
  final pulumi.Input<dynamic>? mode;

  /// Trusted CA certificate config map.
  final pulumi.Input<String?>? trustedCaCertificateConfigMapRef;

  /// Creates a new [TlsProperties].
  /// [mode] Mode for TLS.
  /// [trustedCaCertificateConfigMapRef] Trusted CA certificate config map.
  new({pulumi.Input<dynamic>? mode, this.trustedCaCertificateConfigMapRef})
    : mode = mode ?? pulumi.Input.fromValue('Enabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': ?mode,
      'trustedCaCertificateConfigMapRef': ?trustedCaCertificateConfigMapRef,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], (value) => value),
      trustedCaCertificateConfigMapRef: pulumi.decodeOptionalInput(
        map['trustedCaCertificateConfigMapRef'],
        pulumi.decodeString,
      ),
    );
  }
}
