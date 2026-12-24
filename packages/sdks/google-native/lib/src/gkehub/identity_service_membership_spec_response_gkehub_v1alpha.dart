// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_service_auth_method_response_gkehub_v1alpha.dart';

/// **Anthos Identity Service**: Configuration for a single Membership.
class const IdentityServiceMembershipSpecResponseGkehubV1alpha({
  /// A member may support multiple auth methods.
  required final pulumi.Input<
    List<IdentityServiceAuthMethodResponseGkehubV1alpha>
  >
  authMethods,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authMethods':
          pulumi.Input.mapInputValue<
            List<IdentityServiceAuthMethodResponseGkehubV1alpha>,
            List<Map<String, dynamic>>
          >(
            authMethods,
            (value) =>
                pulumi.Input.encodeList<
                  IdentityServiceAuthMethodResponseGkehubV1alpha,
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
          IdentityServiceAuthMethodResponseGkehubV1alpha.fromMap,
        ),
      ),
    );
  }
}
