// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'broker_authenticator_custom_auth.dart';

/// Custom method for BrokerAuthentication
class const BrokerAuthenticatorMethodCustom({
  /// Optional authentication needed for authenticating with the custom authentication server.
  final pulumi.Input<BrokerAuthenticatorCustomAuth?>? auth,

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
            BrokerAuthenticatorCustomAuth,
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
        BrokerAuthenticatorCustomAuth.fromMap,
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
