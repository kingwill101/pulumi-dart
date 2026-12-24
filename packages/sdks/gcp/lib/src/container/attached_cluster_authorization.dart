// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AttachedClusterAuthorization({
  /// Groups that can perform operations as a cluster admin. A managed
  /// ClusterRoleBinding will be created to grant the `cluster-admin` ClusterRole
  /// to the groups. Up to ten admin groups can be provided.
  /// For more info on RBAC, see
  /// https://kubernetes.io/docs/reference/access-authn-authz/rbac/#user-facing-roles
  final pulumi.Input<List<String>?>? adminGroups,

  /// Users that can perform operations as a cluster admin. A managed
  /// ClusterRoleBinding will be created to grant the `cluster-admin` ClusterRole
  /// to the users. Up to ten admin users can be provided.
  /// For more info on RBAC, see
  /// https://kubernetes.io/docs/reference/access-authn-authz/rbac/#user-facing-roles
  final pulumi.Input<List<String>?>? adminUsers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminGroups': ?adminGroups,
      'adminUsers': ?adminUsers,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminGroups: pulumi.decodeOptionalInput(
        map['adminGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      adminUsers: pulumi.decodeOptionalInput(
        map['adminUsers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
