// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_network_peering_connections_odb_peering_connection.dart';

/// Result data returned by getNetworkPeeringConnections.
class const GetNetworkPeeringConnectionsResult({
  /// List of ODB peering connections. A summary of an ODB peering connection.
  final List<GetNetworkPeeringConnectionsOdbPeeringConnection>?
  odbPeeringConnections,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'odbPeeringConnections': ?switch (odbPeeringConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetNetworkPeeringConnectionsOdbPeeringConnection,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      odbPeeringConnections: pulumi.decodeOptional(
        map['odbPeeringConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          GetNetworkPeeringConnectionsOdbPeeringConnection.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
