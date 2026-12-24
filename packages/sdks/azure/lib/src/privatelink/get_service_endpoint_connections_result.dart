// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_endpoint_connections_private_endpoint_connection.dart';

/// Result data returned by getServiceEndpointConnections.
class const GetServiceEndpointConnectionsResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final List<GetServiceEndpointConnectionsPrivateEndpointConnection>?
  privateEndpointConnections,
  final String? resourceGroupName,
  final String? serviceId,

  /// The name of the private link service.
  final String? serviceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'location': ?location,
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServiceEndpointConnectionsPrivateEndpointConnection,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resourceGroupName': ?resourceGroupName,
      'serviceId': ?serviceId,
      'serviceName': ?serviceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceEndpointConnectionsPrivateEndpointConnection.fromMap,
        ),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceId: pulumi.decodeOptional(map['serviceId'], pulumi.decodeString),
      serviceName: pulumi.decodeOptional(
        map['serviceName'],
        pulumi.decodeString,
      ),
    );
  }
}
