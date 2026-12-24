// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'broker_authenticator_custom_auth_response.dart';

/// Custom method for BrokerAuthentication
class const BrokerAuthenticatorMethodCustomResponse({
  /// Optional authentication needed for authenticating with the custom authentication server.
  final pulumi.Input<BrokerAuthenticatorCustomAuthResponse?>? auth,

  /// Optional CA certificate for validating the custom authentication server's certificate.
  final pulumi.Input<String?>? caCertConfigMap,

  /// Endpoint of the custom authentication server. Must be an HTTPS endpoint.
  required final pulumi.Input<String> endpoint,

  /// Additional HTTP headers to pass to the custom authentication server.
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
