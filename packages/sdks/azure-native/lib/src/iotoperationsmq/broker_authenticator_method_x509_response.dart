// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'broker_authenticator_method_x509_attributes_response.dart';

/// X509 for BrokerAuthentication.
class BrokerAuthenticatorMethodX509Response {
  /// K8S Secret name to mount for username and password.
  final pulumi.Input<BrokerAuthenticatorMethodX509AttributesResponse?>?
  attributes;

  /// Trusted client ca cert config map.
  final pulumi.Input<String?>? trustedClientCaCertConfigMap;

  /// Creates a new [BrokerAuthenticatorMethodX509Response].
  /// [attributes] K8S Secret name to mount for username and password.
  /// [trustedClientCaCertConfigMap] Trusted client ca cert config map.
  new({this.attributes, pulumi.Input<String?>? trustedClientCaCertConfigMap})
    : trustedClientCaCertConfigMap =
          trustedClientCaCertConfigMap ?? pulumi.Input.fromValue('client-ca');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            BrokerAuthenticatorMethodX509AttributesResponse,
            Map<String, dynamic>
          >(attributes, (value) => value.toMap()),
      'trustedClientCaCertConfigMap': ?trustedClientCaCertConfigMap,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalObjectInput(
        map['attributes'],
        BrokerAuthenticatorMethodX509AttributesResponse.fromMap,
      ),
      trustedClientCaCertConfigMap: pulumi.decodeOptionalInput(
        map['trustedClientCaCertConfigMap'],
        pulumi.decodeString,
      ),
    );
  }
}
