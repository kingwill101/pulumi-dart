// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mqtt_bridge_remote_broker_authentication_methods.dart';
import 'mqtt_bridge_remote_broker_connection_tls.dart';

/// MqttBridge RemoteBrokerConnectionSpec details
class MqttBridgeRemoteBrokerConnectionSpec {
  /// The remote broker authentication methods. NOTE - Enum only one method is allowed to be passed.
  final pulumi.Input<MqttBridgeRemoteBrokerAuthenticationMethods>
  authentication;

  /// The endpoint of remote broker to connect to.
  final pulumi.Input<String> endpoint;

  /// Protocol for remote connection.
  final pulumi.Input<dynamic>? protocol;

  /// TLS details for Remote broker Connection.
  final pulumi.Input<MqttBridgeRemoteBrokerConnectionTls> tls;

  /// Creates a new [MqttBridgeRemoteBrokerConnectionSpec].
  /// [authentication] The remote broker authentication methods. NOTE - Enum only one method is allowed to be passed.
  /// [endpoint] The endpoint of remote broker to connect to.
  /// [protocol] Protocol for remote connection.
  /// [tls] TLS details for Remote broker Connection.
  new({
    required this.authentication,
    required this.endpoint,
    pulumi.Input<dynamic>? protocol,
    required this.tls,
  }) : protocol = protocol ?? pulumi.Input.fromValue('mqtt');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          pulumi.Input.mapInputValue<
            MqttBridgeRemoteBrokerAuthenticationMethods,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'endpoint': endpoint,
      'protocol': ?protocol,
      'tls':
          pulumi.Input.mapInputValue<
            MqttBridgeRemoteBrokerConnectionTls,
            Map<String, dynamic>
          >(tls, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeObjectInput(
        map['authentication'],
        MqttBridgeRemoteBrokerAuthenticationMethods.fromMap,
      ),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(map['protocol'], (value) => value),
      tls: pulumi.decodeObjectInput(
        map['tls'],
        MqttBridgeRemoteBrokerConnectionTls.fromMap,
      ),
    );
  }
}
