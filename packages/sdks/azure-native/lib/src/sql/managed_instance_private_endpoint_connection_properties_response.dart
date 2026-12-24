// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_instance_private_endpoint_property_response.dart';
import 'managed_instance_private_link_service_connection_state_property_response.dart';

/// Properties of a private endpoint connection.
class const ManagedInstancePrivateEndpointConnectionPropertiesResponse({
  /// Private endpoint which the connection belongs to.
  final pulumi.Input<ManagedInstancePrivateEndpointPropertyResponse?>?
  privateEndpoint,

  /// Connection State of the Private Endpoint Connection.
  final pulumi.Input<
    ManagedInstancePrivateLinkServiceConnectionStatePropertyResponse?
  >?
  privateLinkServiceConnectionState,

  /// State of the Private Endpoint Connection.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedInstancePrivateEndpointPropertyResponse,
            Map<String, dynamic>
          >(privateEndpoint, (value) => value.toMap()),
      'privateLinkServiceConnectionState':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedInstancePrivateLinkServiceConnectionStatePropertyResponse,
            Map<String, dynamic>
          >(privateLinkServiceConnectionState, (value) => value.toMap()),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateEndpoint: pulumi.decodeOptionalObjectInput(
        map['privateEndpoint'],
        ManagedInstancePrivateEndpointPropertyResponse.fromMap,
      ),
      privateLinkServiceConnectionState: pulumi.decodeOptionalObjectInput(
        map['privateLinkServiceConnectionState'],
        ManagedInstancePrivateLinkServiceConnectionStatePropertyResponse
            .fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
