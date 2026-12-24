// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint_resource.dart';
import 'registry_private_link_service_connection_state.dart';

/// Private endpoint connection definition.
class const RegistryPrivateEndpointConnection({
  /// The group ids
  final pulumi.Input<List<String>?>? groupIds,

  /// This is the private endpoint connection name created on SRP
  /// Full resource id: /subscriptions/{subId}/resourceGroups/{rgName}/providers/Microsoft.MachineLearningServices/{resourceType}/{resourceName}/registryPrivateEndpointConnections/{peConnectionName}
  final pulumi.Input<String?>? id,

  /// Same as workspace location.
  final pulumi.Input<String?>? location,

  /// The PE network resource that is linked to this PE connection.
  final pulumi.Input<PrivateEndpointResource?>? privateEndpoint,

  /// One of null, "Succeeded", "Provisioning", "Failed". While not approved, it's null.
  final pulumi.Input<String?>? provisioningState,

  /// The connection state.
  final pulumi.Input<RegistryPrivateLinkServiceConnectionState?>?
  registryPrivateLinkServiceConnectionState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupIds': ?groupIds,
      'id': ?id,
      'location': ?location,
      'privateEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateEndpointResource,
            Map<String, dynamic>
          >(privateEndpoint, (value) => value.toMap()),
      'provisioningState': ?provisioningState,
      'registryPrivateLinkServiceConnectionState':
          ?pulumi.Input.mapOptionalInputValue<
            RegistryPrivateLinkServiceConnectionState,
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
        PrivateEndpointResource.fromMap,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      registryPrivateLinkServiceConnectionState: pulumi
          .decodeOptionalObjectInput(
            map['registryPrivateLinkServiceConnectionState'],
            RegistryPrivateLinkServiceConnectionState.fromMap,
          ),
    );
  }
}
