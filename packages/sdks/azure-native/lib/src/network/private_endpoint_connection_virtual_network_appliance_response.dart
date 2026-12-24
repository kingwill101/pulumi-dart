// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint_virtual_network_appliance_response.dart';
import 'private_link_service_connection_state_response.dart';

/// PrivateEndpointConnection resource.
class const PrivateEndpointConnectionVirtualNetworkApplianceResponse({
  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The consumer link id.
  required final pulumi.Input<String> linkIdentifier,

  /// Name of the resource.
  final pulumi.Input<String?>? name,

  /// The resource of private end point.
  required final pulumi.Input<PrivateEndpointVirtualNetworkApplianceResponse>
  privateEndpoint,

  /// The location of the private endpoint.
  required final pulumi.Input<String> privateEndpointLocation,

  /// A collection of information about the state of the connection between service consumer and provider.
  final pulumi.Input<PrivateLinkServiceConnectionStateResponse?>?
  privateLinkServiceConnectionState,

  /// The provisioning state of the private endpoint connection resource.
  required final pulumi.Input<String> provisioningState,

  /// Resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': etag,
      'id': ?id,
      'linkIdentifier': linkIdentifier,
      'name': ?name,
      'privateEndpoint':
          pulumi.Input.mapInputValue<
            PrivateEndpointVirtualNetworkApplianceResponse,
            Map<String, dynamic>
          >(privateEndpoint, (value) => value.toMap()),
      'privateEndpointLocation': privateEndpointLocation,
      'privateLinkServiceConnectionState':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateLinkServiceConnectionStateResponse,
            Map<String, dynamic>
          >(privateLinkServiceConnectionState, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      linkIdentifier: pulumi.decodeInput(
        map['linkIdentifier'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateEndpoint: pulumi.decodeObjectInput(
        map['privateEndpoint'],
        PrivateEndpointVirtualNetworkApplianceResponse.fromMap,
      ),
      privateEndpointLocation: pulumi.decodeInput(
        map['privateEndpointLocation'],
        pulumi.decodeString,
      ),
      privateLinkServiceConnectionState: pulumi.decodeOptionalObjectInput(
        map['privateLinkServiceConnectionState'],
        PrivateLinkServiceConnectionStateResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
