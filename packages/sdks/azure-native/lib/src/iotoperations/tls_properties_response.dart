// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Tls properties
class TlsPropertiesResponse {
  /// Mode for TLS.
  final pulumi.Input<String?>? mode;

  /// Trusted CA certificate config map.
  final pulumi.Input<String?>? trustedCaCertificateConfigMapRef;

  /// Creates a new [TlsPropertiesResponse].
  /// [mode] Mode for TLS.
  /// [trustedCaCertificateConfigMapRef] Trusted CA certificate config map.
  new({pulumi.Input<String?>? mode, this.trustedCaCertificateConfigMapRef})
    : mode = mode ?? pulumi.Input.fromValue('Enabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': ?mode,
      'trustedCaCertificateConfigMapRef': ?trustedCaCertificateConfigMapRef,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      trustedCaCertificateConfigMapRef: pulumi.decodeOptionalInput(
        map['trustedCaCertificateConfigMapRef'],
        pulumi.decodeString,
      ),
    );
  }
}
