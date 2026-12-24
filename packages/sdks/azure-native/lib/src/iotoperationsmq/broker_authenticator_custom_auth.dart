// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'broker_authenticator_custom_auth_x509.dart';

/// Custom Authentication properties
class const BrokerAuthenticatorCustomAuth({
  /// X509 Custom Auth type details.
  required final pulumi.Input<BrokerAuthenticatorCustomAuthX509> x509,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'x509':
          pulumi.Input.mapInputValue<
            BrokerAuthenticatorCustomAuthX509,
            Map<String, dynamic>
          >(x509, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      x509: pulumi.decodeObjectInput(
        map['x509'],
        BrokerAuthenticatorCustomAuthX509.fromMap,
      ),
    );
  }
}
