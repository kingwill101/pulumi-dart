// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_config_response.dart';

/// BrokerAuthorization Resource properties
class const BrokerAuthorizationPropertiesResponse({
  /// The list of authorization policies supported by the Authorization Resource.
  required final pulumi.Input<AuthorizationConfigResponse>
  authorizationPolicies,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationPolicies':
          pulumi.Input.mapInputValue<
            AuthorizationConfigResponse,
            Map<String, dynamic>
          >(authorizationPolicies, (value) => value.toMap()),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationPolicies: pulumi.decodeObjectInput(
        map['authorizationPolicies'],
        AuthorizationConfigResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
