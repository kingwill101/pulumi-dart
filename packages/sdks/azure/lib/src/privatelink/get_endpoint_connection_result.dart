// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_endpoint_connection_network_interface.dart';
import 'get_endpoint_connection_private_service_connection.dart';

/// Result data returned by getEndpointConnection.
class const GetEndpointConnectionResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The supported Azure location where the resource exists.
  final String? location,

  /// The name of the private endpoint.
  final String? name,
  final List<GetEndpointConnectionNetworkInterface>? networkInterfaces,
  final List<GetEndpointConnectionPrivateServiceConnection>?
  privateServiceConnections,
  final String? resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'networkInterfaces': ?switch (networkInterfaces) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEndpointConnectionNetworkInterface,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'privateServiceConnections': ?switch (privateServiceConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetEndpointConnectionPrivateServiceConnection,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resourceGroupName': ?resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkInterfaces: pulumi.decodeOptional(
        map['networkInterfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEndpointConnectionNetworkInterface.fromMap,
        ),
      ),
      privateServiceConnections: pulumi.decodeOptional(
        map['privateServiceConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          GetEndpointConnectionPrivateServiceConnection.fromMap,
        ),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
