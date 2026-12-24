// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'broker_authenticator_methods.dart';

/// BrokerAuthentication Resource properties
class const BrokerAuthenticationProperties({
  /// Defines a set of Broker authentication methods to be used on `BrokerListeners`. For each array element one authenticator type supported.
  required final pulumi.Input<List<BrokerAuthenticatorMethods>>
  authenticationMethods,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationMethods':
          pulumi.Input.mapInputValue<
            List<BrokerAuthenticatorMethods>,
            List<Map<String, dynamic>>
          >(
            authenticationMethods,
            (value) =>
                pulumi.Input.encodeList<
                  BrokerAuthenticatorMethods,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationMethods: pulumi.decodeInput(
        map['authenticationMethods'],
        (value) =>
            pulumi.decodeObjectList(value, BrokerAuthenticatorMethods.fromMap),
      ),
    );
  }
}
