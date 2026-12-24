// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_cluster_security_config_authorization_admin_user.dart';

class const BareMetalClusterSecurityConfigAuthorization({
  /// Users that will be granted the cluster-admin role on the cluster, providing full access to the cluster.
  /// Structure is documented below.
  required final pulumi.Input<
    List<BareMetalClusterSecurityConfigAuthorizationAdminUser>
  >
  adminUsers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminUsers':
          pulumi.Input.mapInputValue<
            List<BareMetalClusterSecurityConfigAuthorizationAdminUser>,
            List<Map<String, dynamic>>
          >(
            adminUsers,
            (value) =>
                pulumi.Input.encodeList<
                  BareMetalClusterSecurityConfigAuthorizationAdminUser,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminUsers: pulumi.decodeInput(
        map['adminUsers'],
        (value) => pulumi.decodeObjectList(
          value,
          BareMetalClusterSecurityConfigAuthorizationAdminUser.fromMap,
        ),
      ),
    );
  }
}
