// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_user.dart';

/// Authorization defines the On-Prem cluster authorization configuration to bootstrap onto the admin cluster.
class const Authorization({
  /// For VMware and bare metal user clusters, users will be granted the cluster-admin role on the cluster, which provides full administrative access to the cluster. For bare metal admin clusters, users will be granted the cluster-view role, which limits users to read-only access.
  final pulumi.Input<List<ClusterUser>?>? adminUsers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminUsers':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterUser>,
            List<Map<String, dynamic>>
          >(
            adminUsers,
            (value) =>
                pulumi.Input.encodeList<ClusterUser, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminUsers: pulumi.decodeOptionalInput(
        map['adminUsers'],
        (value) => pulumi.decodeObjectList(value, ClusterUser.fromMap),
      ),
    );
  }
}
