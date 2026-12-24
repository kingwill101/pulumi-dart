// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'remote_private_link_service_connection_state.dart';

/// Private Endpoint Connection properties.
class const PrivateEndpointConnectionProperties({
  /// State of the Private Link Service connection.
  final pulumi.Input<RemotePrivateLinkServiceConnectionState?>?
  privateLinkServiceConnectionState,

  /// State of Private Endpoint Connection.
  final pulumi.Input<dynamic>? provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateLinkServiceConnectionState':
          ?pulumi.Input.mapOptionalInputValue<
            RemotePrivateLinkServiceConnectionState,
            Map<String, dynamic>
          >(privateLinkServiceConnectionState, (value) => value.toMap()),
      'provisioningState': ?provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateLinkServiceConnectionState: pulumi.decodeOptionalObjectInput(
        map['privateLinkServiceConnectionState'],
        RemotePrivateLinkServiceConnectionState.fromMap,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        (value) => value,
      ),
    );
  }
}
