// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_authorization_admin_users.dart';

class const ClusterAuthorization({
  /// User that will be granted the cluster-admin role on the cluster, providing
  /// full access to the cluster. Currently, this is a singular field, but will
  /// be expanded to allow multiple admins in the future.
  /// Structure is documented below.
  required final pulumi.Input<ClusterAuthorizationAdminUsers> adminUsers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminUsers':
          pulumi.Input.mapInputValue<
            ClusterAuthorizationAdminUsers,
            Map<String, dynamic>
          >(adminUsers, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminUsers: pulumi.decodeObjectInput(
        map['adminUsers'],
        ClusterAuthorizationAdminUsers.fromMap,
      ),
    );
  }
}
