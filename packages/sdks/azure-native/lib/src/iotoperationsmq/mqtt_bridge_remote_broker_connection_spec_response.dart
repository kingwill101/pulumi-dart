// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mqtt_bridge_remote_broker_authentication_methods_response.dart';
import 'mqtt_bridge_remote_broker_connection_tls_response.dart';

/// MqttBridge RemoteBrokerConnectionSpec details
class MqttBridgeRemoteBrokerConnectionSpecResponse {
  /// The remote broker authentication methods. NOTE - Enum only one method is allowed to be passed.
  final pulumi.Input<MqttBridgeRemoteBrokerAuthenticationMethodsResponse>
  authentication;

  /// The endpoint of remote broker to connect to.
  final pulumi.Input<String> endpoint;

  /// Protocol for remote connection.
  final pulumi.Input<String?>? protocol;

  /// TLS details for Remote broker Connection.
  final pulumi.Input<MqttBridgeRemoteBrokerConnectionTlsResponse> tls;

  /// Creates a new [MqttBridgeRemoteBrokerConnectionSpecResponse].
  /// [authentication] The remote broker authentication methods. NOTE - Enum only one method is allowed to be passed.
  /// [endpoint] The endpoint of remote broker to connect to.
  /// [protocol] Protocol for remote connection.
  /// [tls] TLS details for Remote broker Connection.
  new({
    required this.authentication,
    required this.endpoint,
    pulumi.Input<String?>? protocol,
    required this.tls,
  }) : protocol = protocol ?? pulumi.Input.fromValue('mqtt');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          pulumi.Input.mapInputValue<
            MqttBridgeRemoteBrokerAuthenticationMethodsResponse,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'endpoint': endpoint,
      'protocol': ?protocol,
      'tls':
          pulumi.Input.mapInputValue<
            MqttBridgeRemoteBrokerConnectionTlsResponse,
            Map<String, dynamic>
          >(tls, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeObjectInput(
        map['authentication'],
        MqttBridgeRemoteBrokerAuthenticationMethodsResponse.fromMap,
      ),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      tls: pulumi.decodeObjectInput(
        map['tls'],
        MqttBridgeRemoteBrokerConnectionTlsResponse.fromMap,
      ),
    );
  }
}
