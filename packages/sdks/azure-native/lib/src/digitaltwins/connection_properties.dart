// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_properties_private_link_service_connection_state.dart';

/// The properties of a private endpoint connection.
class const ConnectionProperties({
  /// The list of group ids for the private endpoint connection.
  final pulumi.Input<List<String>?>? groupIds,

  /// The connection state.
  final pulumi.Input<ConnectionPropertiesPrivateLinkServiceConnectionState?>?
  privateLinkServiceConnectionState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupIds': ?groupIds,
      'privateLinkServiceConnectionState':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionPropertiesPrivateLinkServiceConnectionState,
            Map<String, dynamic>
          >(privateLinkServiceConnectionState, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupIds: pulumi.decodeOptionalInput(
        map['groupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      privateLinkServiceConnectionState: pulumi.decodeOptionalObjectInput(
        map['privateLinkServiceConnectionState'],
        ConnectionPropertiesPrivateLinkServiceConnectionState.fromMap,
      ),
    );
  }
}
