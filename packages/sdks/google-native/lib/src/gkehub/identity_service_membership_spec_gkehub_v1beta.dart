// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity_service_auth_method_gkehub_v1beta.dart';

/// **Anthos Identity Service**: Configuration for a single Membership.
class const IdentityServiceMembershipSpecGkehubV1beta({
  /// A member may support multiple auth methods.
  final pulumi.Input<List<IdentityServiceAuthMethodGkehubV1beta>?>? authMethods,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authMethods':
          ?pulumi.Input.mapOptionalInputValue<
            List<IdentityServiceAuthMethodGkehubV1beta>,
            List<Map<String, dynamic>>
          >(
            authMethods,
            (value) =>
                pulumi.Input.encodeList<
                  IdentityServiceAuthMethodGkehubV1beta,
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
          IdentityServiceAuthMethodGkehubV1beta.fromMap,
        ),
      ),
    );
  }
}
