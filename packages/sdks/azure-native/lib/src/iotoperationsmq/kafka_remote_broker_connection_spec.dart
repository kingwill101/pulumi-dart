// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kafka_remote_broker_authentication_properties.dart';
import 'kafka_remote_broker_connection_tls.dart';

/// Kafka RemoteBrokerConnectionSpec details
class const KafkaRemoteBrokerConnectionSpec({
  /// The remote broker authentication methods.
  required final pulumi.Input<KafkaRemoteBrokerAuthenticationProperties>
  authentication,

  /// The endpoint of remote broker to connect to.
  required final pulumi.Input<String> endpoint,

  /// TLS details for Remote broker Connection.
  required final pulumi.Input<KafkaRemoteBrokerConnectionTls> tls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          pulumi.Input.mapInputValue<
            KafkaRemoteBrokerAuthenticationProperties,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'endpoint': endpoint,
      'tls':
          pulumi.Input.mapInputValue<
            KafkaRemoteBrokerConnectionTls,
            Map<String, dynamic>
          >(tls, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeObjectInput(
        map['authentication'],
        KafkaRemoteBrokerAuthenticationProperties.fromMap,
      ),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      tls: pulumi.decodeObjectInput(
        map['tls'],
        KafkaRemoteBrokerConnectionTls.fromMap,
      ),
    );
  }
}
