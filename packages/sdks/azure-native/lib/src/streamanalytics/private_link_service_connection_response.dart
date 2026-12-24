// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_link_connection_state_response.dart';

/// A grouping of information about the connection to the remote resource.
class const PrivateLinkServiceConnectionResponse({
  /// The ID(s) of the group(s) obtained from the remote resource that this private endpoint should connect to. Required on PUT (CreateOrUpdate) requests.
  final pulumi.Input<List<String>?>? groupIds,

  /// A collection of read-only information about the state of the connection to the private remote resource.
  final pulumi.Input<PrivateLinkConnectionStateResponse?>?
  privateLinkServiceConnectionState,

  /// The resource id of the private link service. Required on PUT (CreateOrUpdate) requests.
  final pulumi.Input<String?>? privateLinkServiceId,

  /// A message passed to the owner of the remote resource with this connection request. Restricted to 140 chars.
  required final pulumi.Input<String> requestMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupIds': ?groupIds,
      'privateLinkServiceConnectionState':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateLinkConnectionStateResponse,
            Map<String, dynamic>
          >(privateLinkServiceConnectionState, (value) => value.toMap()),
      'privateLinkServiceId': ?privateLinkServiceId,
      'requestMessage': requestMessage,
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
        PrivateLinkConnectionStateResponse.fromMap,
      ),
      privateLinkServiceId: pulumi.decodeOptionalInput(
        map['privateLinkServiceId'],
        pulumi.decodeString,
      ),
      requestMessage: pulumi.decodeInput(
        map['requestMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
