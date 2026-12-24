// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// MqttBridge RemoteBrokerConnection TLS details
class const MqttBridgeRemoteBrokerConnectionTlsResponse({
  /// Tls Enabled on Remote Broker Connection.
  required final pulumi.Input<bool> tlsEnabled,

  /// Trusted CA certificate name for Remote Broker.
  final pulumi.Input<String?>? trustedCaCertificateConfigMap,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tlsEnabled': tlsEnabled,
      'trustedCaCertificateConfigMap': ?trustedCaCertificateConfigMap,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tlsEnabled: pulumi.decodeInput(map['tlsEnabled'], pulumi.decodeBool),
      trustedCaCertificateConfigMap: pulumi.decodeOptionalInput(
        map['trustedCaCertificateConfigMap'],
        pulumi.decodeString,
      ),
    );
  }
}
