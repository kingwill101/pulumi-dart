// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'broker_authenticator_methods_response.dart';

/// BrokerAuthentication Resource properties
class const BrokerAuthenticationPropertiesResponse({
  /// Defines a set of Broker authentication methods to be used on `BrokerListeners`. For each array element one authenticator type supported.
  required final pulumi.Input<List<BrokerAuthenticatorMethodsResponse>>
  authenticationMethods,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationMethods':
          pulumi.Input.mapInputValue<
            List<BrokerAuthenticatorMethodsResponse>,
            List<Map<String, dynamic>>
          >(
            authenticationMethods,
            (value) =>
                pulumi.Input.encodeList<
                  BrokerAuthenticatorMethodsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationMethods: pulumi.decodeInput(
        map['authenticationMethods'],
        (value) => pulumi.decodeObjectList(
          value,
          BrokerAuthenticatorMethodsResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
