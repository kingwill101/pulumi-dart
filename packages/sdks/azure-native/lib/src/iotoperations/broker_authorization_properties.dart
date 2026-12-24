// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_config.dart';

/// BrokerAuthorization Resource properties
class const BrokerAuthorizationProperties({
  /// The list of authorization policies supported by the Authorization Resource.
  required final pulumi.Input<AuthorizationConfig> authorizationPolicies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationPolicies':
          pulumi.Input.mapInputValue<AuthorizationConfig, Map<String, dynamic>>(
            authorizationPolicies,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationPolicies: pulumi.decodeObjectInput(
        map['authorizationPolicies'],
        AuthorizationConfig.fromMap,
      ),
    );
  }
}
