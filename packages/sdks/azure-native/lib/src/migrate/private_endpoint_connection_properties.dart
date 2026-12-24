// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_link_service_connection_state.dart';

/// Private endpoint connection properties.
class const PrivateEndpointConnectionProperties({
  /// State of the private endpoint connection.
  final pulumi.Input<PrivateLinkServiceConnectionState?>?
  privateLinkServiceConnectionState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateLinkServiceConnectionState':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateLinkServiceConnectionState,
            Map<String, dynamic>
          >(privateLinkServiceConnectionState, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateLinkServiceConnectionState: pulumi.decodeOptionalObjectInput(
        map['privateLinkServiceConnectionState'],
        PrivateLinkServiceConnectionState.fromMap,
      ),
    );
  }
}
