// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_user_response.dart';

/// Authorization defines the On-Prem cluster authorization configuration to bootstrap onto the admin cluster.
class const AuthorizationResponse({
  /// For VMware and bare metal user clusters, users will be granted the cluster-admin role on the cluster, which provides full administrative access to the cluster. For bare metal admin clusters, users will be granted the cluster-view role, which limits users to read-only access.
  required final pulumi.Input<List<ClusterUserResponse>> adminUsers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminUsers':
          pulumi.Input.mapInputValue<
            List<ClusterUserResponse>,
            List<Map<String, dynamic>>
          >(
            adminUsers,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterUserResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminUsers: pulumi.decodeInput(
        map['adminUsers'],
        (value) => pulumi.decodeObjectList(value, ClusterUserResponse.fromMap),
      ),
    );
  }
}
