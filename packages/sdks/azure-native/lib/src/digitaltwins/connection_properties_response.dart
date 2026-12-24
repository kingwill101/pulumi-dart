// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_properties_response_private_link_service_connection_state.dart';
import 'private_endpoint_response.dart';

/// The properties of a private endpoint connection.
class const ConnectionPropertiesResponse({
  /// The list of group ids for the private endpoint connection.
  final pulumi.Input<List<String>?>? groupIds,

  /// The private endpoint.
  final pulumi.Input<PrivateEndpointResponse?>? privateEndpoint,

  /// The connection state.
  final pulumi.Input<
    ConnectionPropertiesResponsePrivateLinkServiceConnectionState?
  >?
  privateLinkServiceConnectionState,

  /// The provisioning state.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupIds': ?groupIds,
      'privateEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateEndpointResponse,
            Map<String, dynamic>
          >(privateEndpoint, (value) => value.toMap()),
      'privateLinkServiceConnectionState':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionPropertiesResponsePrivateLinkServiceConnectionState,
            Map<String, dynamic>
          >(privateLinkServiceConnectionState, (value) => value.toMap()),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupIds: pulumi.decodeOptionalInput(
        map['groupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      privateEndpoint: pulumi.decodeOptionalObjectInput(
        map['privateEndpoint'],
        PrivateEndpointResponse.fromMap,
      ),
      privateLinkServiceConnectionState: pulumi.decodeOptionalObjectInput(
        map['privateLinkServiceConnectionState'],
        ConnectionPropertiesResponsePrivateLinkServiceConnectionState.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
