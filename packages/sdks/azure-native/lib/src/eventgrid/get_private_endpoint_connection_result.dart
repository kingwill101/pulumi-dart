// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_state_response.dart';
import 'private_endpoint_response.dart';

/// Result data returned by getPrivateEndpointConnection.
class const GetPrivateEndpointConnectionResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// GroupIds from the private link service resource.
  final List<String>? groupIds,

  /// Fully qualified identifier of the resource.
  final String? id,

  /// Name of the resource.
  final String? name,

  /// The Private Endpoint resource for this Connection.
  final PrivateEndpointResponse? privateEndpoint,

  /// Details about the state of the connection.
  final ConnectionStateResponse? privateLinkServiceConnectionState,

  /// Provisioning state of the Private Endpoint Connection.
  final String? provisioningState,

  /// Type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'groupIds': ?groupIds,
      'id': ?id,
      'name': ?name,
      'privateEndpoint': ?privateEndpoint?.toMap(),
      'privateLinkServiceConnectionState': ?privateLinkServiceConnectionState
          ?.toMap(),
      'provisioningState': ?provisioningState,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      groupIds: pulumi.decodeOptional(
        map['groupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateEndpoint: pulumi.decodeNullableObject(
        map['privateEndpoint'],
        PrivateEndpointResponse.fromMap,
      ),
      privateLinkServiceConnectionState: pulumi.decodeNullableObject(
        map['privateLinkServiceConnectionState'],
        ConnectionStateResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
