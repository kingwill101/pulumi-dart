// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'local_broker_authentication_methods.dart';
import 'local_broker_connection_tls.dart';

/// Mqtt Local Broker ConnectionSpec details
class LocalBrokerConnectionSpec {
  /// The authentication methods for LocalBroker connection. NOTE - Enum only one method at a time is supported.
  final pulumi.Input<LocalBrokerAuthenticationMethods?>? authentication;

  /// The endpoint of local broker to connect to.
  final pulumi.Input<String?>? endpoint;

  /// TLS details for Local broker Connection.
  final pulumi.Input<LocalBrokerConnectionTls?>? tls;

  /// Creates a new [LocalBrokerConnectionSpec].
  /// [authentication] The authentication methods for LocalBroker connection. NOTE - Enum only one method at a time is supported.
  /// [endpoint] The endpoint of local broker to connect to.
  /// [tls] TLS details for Local broker Connection.
  new({this.authentication, pulumi.Input<String?>? endpoint, this.tls})
    : endpoint =
          endpoint ?? pulumi.Input.fromValue('aio-mq-dmqtt-frontend:1883');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            LocalBrokerAuthenticationMethods,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
      'endpoint': ?endpoint,
      'tls':
          ?pulumi.Input.mapOptionalInputValue<
            LocalBrokerConnectionTls,
            Map<String, dynamic>
          >(tls, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        LocalBrokerAuthenticationMethods.fromMap,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      tls: pulumi.decodeOptionalObjectInput(
        map['tls'],
        LocalBrokerConnectionTls.fromMap,
      ),
    );
  }
}
