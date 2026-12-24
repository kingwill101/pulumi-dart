// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kafka_remote_broker_authentication_properties_response.dart';
import 'kafka_remote_broker_connection_tls_response.dart';

/// Kafka RemoteBrokerConnectionSpec details
class const KafkaRemoteBrokerConnectionSpecResponse({
  /// The remote broker authentication methods.
  required final pulumi.Input<KafkaRemoteBrokerAuthenticationPropertiesResponse>
  authentication,

  /// The endpoint of remote broker to connect to.
  required final pulumi.Input<String> endpoint,

  /// TLS details for Remote broker Connection.
  required final pulumi.Input<KafkaRemoteBrokerConnectionTlsResponse> tls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          pulumi.Input.mapInputValue<
            KafkaRemoteBrokerAuthenticationPropertiesResponse,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'endpoint': endpoint,
      'tls':
          pulumi.Input.mapInputValue<
            KafkaRemoteBrokerConnectionTlsResponse,
            Map<String, dynamic>
          >(tls, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeObjectInput(
        map['authentication'],
        KafkaRemoteBrokerAuthenticationPropertiesResponse.fromMap,
      ),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      tls: pulumi.decodeObjectInput(
        map['tls'],
        KafkaRemoteBrokerConnectionTlsResponse.fromMap,
      ),
    );
  }
}
