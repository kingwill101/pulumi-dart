// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_service_auth_method_response.dart';

/// **Anthos Identity Service**: Configuration for a single Membership.
class const IdentityServiceMembershipSpecResponse({
  /// A member may support multiple auth methods.
  required final pulumi.Input<List<IdentityServiceAuthMethodResponse>>
  authMethods,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authMethods':
          pulumi.Input.mapInputValue<
            List<IdentityServiceAuthMethodResponse>,
            List<Map<String, dynamic>>
          >(
            authMethods,
            (value) =>
                pulumi.Input.encodeList<
                  IdentityServiceAuthMethodResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authMethods: pulumi.decodeInput(
        map['authMethods'],
        (value) => pulumi.decodeObjectList(
          value,
          IdentityServiceAuthMethodResponse.fromMap,
        ),
      ),
    );
  }
}
