// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_link_service_connection_state.dart';

/// PrivateLinkServiceConnection resource.
class const PrivateLinkServiceConnection({
  /// The ID(s) of the group(s) obtained from the remote resource that this private endpoint should connect to.
  final pulumi.Input<List<String>?>? groupIds,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// A collection of read-only information about the state of the connection to the remote resource.
  final pulumi.Input<PrivateLinkServiceConnectionState?>?
  privateLinkServiceConnectionState,

  /// The resource id of private link service.
  final pulumi.Input<String?>? privateLinkServiceId,

  /// A message passed to the owner of the remote resource with this connection request. Restricted to 140 chars.
  final pulumi.Input<String?>? requestMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupIds': ?groupIds,
      'id': ?id,
      'name': ?name,
      'privateLinkServiceConnectionState':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateLinkServiceConnectionState,
            Map<String, dynamic>
          >(privateLinkServiceConnectionState, (value) => value.toMap()),
      'privateLinkServiceId': ?privateLinkServiceId,
      'requestMessage': ?requestMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupIds: pulumi.decodeOptionalInput(
        map['groupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateLinkServiceConnectionState: pulumi.decodeOptionalObjectInput(
        map['privateLinkServiceConnectionState'],
        PrivateLinkServiceConnectionState.fromMap,
      ),
      privateLinkServiceId: pulumi.decodeOptionalInput(
        map['privateLinkServiceId'],
        pulumi.decodeString,
      ),
      requestMessage: pulumi.decodeOptionalInput(
        map['requestMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
