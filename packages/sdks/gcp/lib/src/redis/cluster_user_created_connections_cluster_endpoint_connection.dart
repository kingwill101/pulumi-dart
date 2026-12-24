// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_user_created_connections_cluster_endpoint_connection_psc_connection.dart';

class const ClusterUserCreatedConnectionsClusterEndpointConnection({
  /// Detailed information of a PSC connection that is created by the customer
  /// who owns the cluster.
  /// Structure is documented below.
  final pulumi.Input<
    ClusterUserCreatedConnectionsClusterEndpointConnectionPscConnection?
  >?
  pscConnection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pscConnection':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterUserCreatedConnectionsClusterEndpointConnectionPscConnection,
            Map<String, dynamic>
          >(pscConnection, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      pscConnection: pulumi.decodeOptionalObjectInput(
        map['pscConnection'],
        ClusterUserCreatedConnectionsClusterEndpointConnectionPscConnection
            .fromMap,
      ),
    );
  }
}
