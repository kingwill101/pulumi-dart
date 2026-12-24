// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint_resource_response.dart';
import 'registry_private_link_service_connection_state_response.dart';

/// Private endpoint connection definition.
class const RegistryPrivateEndpointConnectionResponse({
  /// The group ids
  final pulumi.Input<List<String>?>? groupIds,

  /// This is the private endpoint connection name created on SRP
  /// Full resource id: /subscriptions/{subId}/resourceGroups/{rgName}/providers/Microsoft.MachineLearningServices/{resourceType}/{resourceName}/registryPrivateEndpointConnections/{peConnectionName}
  final pulumi.Input<String?>? id,

  /// Same as workspace location.
  final pulumi.Input<String?>? location,

  /// The PE network resource that is linked to this PE connection.
  final pulumi.Input<PrivateEndpointResourceResponse?>? privateEndpoint,

  /// One of null, "Succeeded", "Provisioning", "Failed". While not approved, it's null.
  final pulumi.Input<String?>? provisioningState,

  /// The connection state.
  final pulumi.Input<RegistryPrivateLinkServiceConnectionStateResponse?>?
  registryPrivateLinkServiceConnectionState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupIds': ?groupIds,
      'id': ?id,
      'location': ?location,
      'privateEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateEndpointResourceResponse,
            Map<String, dynamic>
          >(privateEndpoint, (value) => value.toMap()),
      'provisioningState': ?provisioningState,
      'registryPrivateLinkServiceConnectionState':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryPrivateLinkServiceConnectionStateResponse,
            Map<String, dynamic>
          >(
            registryPrivateLinkServiceConnectionState,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupIds: pulumi.decodeOptionalInput(
        map['groupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      privateEndpoint: pulumi.decodeOptionalObjectInput(
        map['privateEndpoint'],
        PrivateEndpointResourceResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      registryPrivateLinkServiceConnectionState: pulumi
          .decodeOptionalObjectInput(
            map['registryPrivateLinkServiceConnectionState'],
            RegistryPrivateLinkServiceConnectionStateResponse.fromMap,
          ),
    );
  }
}
