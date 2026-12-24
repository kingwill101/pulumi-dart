// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'broker_authenticator_custom_auth_response.dart';

/// Custom method for BrokerAuthentication
class const BrokerAuthenticatorMethodCustomResponse({
  /// Custom Broker Authentication Method.
  final pulumi.Input<BrokerAuthenticatorCustomAuthResponse?>? auth,

  /// CA cert config map to use.
  final pulumi.Input<String?>? caCertConfigMap,

  /// Endpoint to connect to.
  required final pulumi.Input<String> endpoint,

  /// Configuration Headers to use.
  final pulumi.Input<Map<String, String>?>? headers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'auth':
          ?pulumi.Input.mapOptionalInputValue<
            BrokerAuthenticatorCustomAuthResponse,
            Map<String, dynamic>
          >(auth, (value) => value.toMap()),
      'caCertConfigMap': ?caCertConfigMap,
      'endpoint': endpoint,
      'headers': ?headers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      auth: pulumi.decodeOptionalObjectInput(
        map['auth'],
        BrokerAuthenticatorCustomAuthResponse.fromMap,
      ),
      caCertConfigMap: pulumi.decodeOptionalInput(
        map['caCertConfigMap'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      headers: pulumi.decodeOptionalInput(
        map['headers'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
