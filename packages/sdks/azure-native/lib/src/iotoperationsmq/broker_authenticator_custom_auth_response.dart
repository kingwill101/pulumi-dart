// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'broker_authenticator_custom_auth_x509_response.dart';

/// Custom Authentication properties
class const BrokerAuthenticatorCustomAuthResponse({
  /// X509 Custom Auth type details.
  required final pulumi.Input<BrokerAuthenticatorCustomAuthX509Response> x509,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'x509':
          pulumi.Input.mapInputValue<
            BrokerAuthenticatorCustomAuthX509Response,
            Map<String, dynamic>
          >(x509, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      x509: pulumi.decodeObjectInput(
        map['x509'],
        BrokerAuthenticatorCustomAuthX509Response.fromMap,
      ),
    );
  }
}
