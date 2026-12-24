// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Mqtt Local Broker Connection TLS details
class LocalBrokerConnectionTlsResponse {
  /// Tls Enabled on Local Broker Connection.
  final pulumi.Input<bool?>? tlsEnabled;

  /// Trusted CA certificate config map name for Local Broker.
  final pulumi.Input<String?>? trustedCaCertificateConfigMap;

  /// Creates a new [LocalBrokerConnectionTlsResponse].
  /// [tlsEnabled] Tls Enabled on Local Broker Connection.
  /// [trustedCaCertificateConfigMap] Trusted CA certificate config map name for Local Broker.
  new({pulumi.Input<bool?>? tlsEnabled, this.trustedCaCertificateConfigMap})
    : tlsEnabled = tlsEnabled ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tlsEnabled': ?tlsEnabled,
      'trustedCaCertificateConfigMap': ?trustedCaCertificateConfigMap,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tlsEnabled: pulumi.decodeOptionalInput(
        map['tlsEnabled'],
        pulumi.decodeBool,
      ),
      trustedCaCertificateConfigMap: pulumi.decodeOptionalInput(
        map['trustedCaCertificateConfigMap'],
        pulumi.decodeString,
      ),
    );
  }
}
