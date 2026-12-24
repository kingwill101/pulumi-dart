// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_service_auth_method_gkehub_v1alpha.dart';

/// **Anthos Identity Service**: Configuration for a single Membership.
class const IdentityServiceMembershipSpecGkehubV1alpha({
  /// A member may support multiple auth methods.
  final pulumi.Input<List<IdentityServiceAuthMethodGkehubV1alpha>?>?
  authMethods,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authMethods':
          ?pulumi.Input.mapOptionalInputValue<
            List<IdentityServiceAuthMethodGkehubV1alpha>,
            List<Map<String, dynamic>>
          >(
            authMethods,
            (value) =>
                pulumi.Input.encodeList<
                  IdentityServiceAuthMethodGkehubV1alpha,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authMethods: pulumi.decodeOptionalInput(
        map['authMethods'],
        (value) => pulumi.decodeObjectList(
          value,
          IdentityServiceAuthMethodGkehubV1alpha.fromMap,
        ),
      ),
    );
  }
}
