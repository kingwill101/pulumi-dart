// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'akri_connectors_service_account_authentication_response.dart';
import 'tls_properties_response.dart';

/// AkriConnectorsMqttConnectionConfiguration properties.
class const AkriConnectorsMqttConnectionConfigurationResponse({
  /// Authentication properties.
  final pulumi.Input<AkriConnectorsServiceAccountAuthenticationResponse?>?
  authentication,

  /// Host of the Broker in the form of &lt;hostname&gt;:&lt;port&gt;.
  final pulumi.Input<String?>? host,

  /// KeepAlive for connection in seconds.
  final pulumi.Input<int?>? keepAliveSeconds,

  /// The max number of messages to keep in flight. For subscribe, this is the receive maximum. For publish, this is the maximum number of messages to send before waiting for an ack.
  final pulumi.Input<int?>? maxInflightMessages,

  /// The protocol to use for the connection. Currently only `mqtt` is supported.
  final pulumi.Input<String?>? protocol,

  /// Session expiry in seconds.
  final pulumi.Input<int?>? sessionExpirySeconds,

  /// TLS configuration.
  final pulumi.Input<TlsPropertiesResponse?>? tls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            AkriConnectorsServiceAccountAuthenticationResponse,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'host': ?host,
      'keepAliveSeconds': ?keepAliveSeconds,
      'maxInflightMessages': ?maxInflightMessages,
      'protocol': ?protocol,
      'sessionExpirySeconds': ?sessionExpirySeconds,
      'tls':
          ?pulumi.Input.mapOptionalInputValue<
            TlsPropertiesResponse,
            Map<String, dynamic>
          >(tls, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        AkriConnectorsServiceAccountAuthenticationResponse.fromMap,
      ),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      keepAliveSeconds: pulumi.decodeOptionalInput(
        map['keepAliveSeconds'],
        pulumi.decodeInt,
      ),
      maxInflightMessages: pulumi.decodeOptionalInput(
        map['maxInflightMessages'],
        pulumi.decodeInt,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      sessionExpirySeconds: pulumi.decodeOptionalInput(
        map['sessionExpirySeconds'],
        pulumi.decodeInt,
      ),
      tls: pulumi.decodeOptionalObjectInput(
        map['tls'],
        TlsPropertiesResponse.fromMap,
      ),
    );
  }
}
