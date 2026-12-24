// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint.dart';
import 'private_link_service_connection_state.dart';

/// Private Endpoint Connection Response Properties
class const PrivateEndpointConnection({
  /// Group Ids for the Private Endpoint
  final pulumi.Input<List<dynamic>?>? groupIds,

  /// Gets or sets private endpoint associated with the private endpoint connection
  final pulumi.Input<PrivateEndpoint?>? privateEndpoint,

  /// Gets or sets private link service connection state
  final pulumi.Input<PrivateLinkServiceConnectionState?>?
  privateLinkServiceConnectionState,

  /// Gets or sets provisioning state of the private endpoint connection
  final pulumi.Input<dynamic>? provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupIds': ?groupIds,
      'privateEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateEndpoint,
            Map<String, dynamic>
          >(privateEndpoint, (value) => value.toMap()),
      'privateLinkServiceConnectionState':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateLinkServiceConnectionState,
            Map<String, dynamic>
          >(privateLinkServiceConnectionState, (value) => value.toMap()),
      'provisioningState': ?provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupIds: pulumi.decodeOptionalInput(
        map['groupIds'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      privateEndpoint: pulumi.decodeOptionalObjectInput(
        map['privateEndpoint'],
        PrivateEndpoint.fromMap,
      ),
      privateLinkServiceConnectionState: pulumi.decodeOptionalObjectInput(
        map['privateLinkServiceConnectionState'],
        PrivateLinkServiceConnectionState.fromMap,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        (value) => value,
      ),
    );
  }
}
