// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_user_created_connections_cluster_endpoint_connection.dart';

class const ClusterUserCreatedConnectionsClusterEndpoint({
  /// Structure is documented below.
  final pulumi.Input<
    List<ClusterUserCreatedConnectionsClusterEndpointConnection>?
  >?
  connections,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connections':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterUserCreatedConnectionsClusterEndpointConnection>,
            List<Map<String, dynamic>>
          >(
            connections,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterUserCreatedConnectionsClusterEndpointConnection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connections: pulumi.decodeOptionalInput(
        map['connections'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterUserCreatedConnectionsClusterEndpointConnection.fromMap,
        ),
      ),
    );
  }
}
