// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_connectivity_information.dart';
import 'private_link_service_connection_state.dart';

/// Private link service proxy details.
class const PrivateLinkServiceProxy({
  /// Group connectivity information.
  final pulumi.Input<List<GroupConnectivityInformation>?>?
  groupConnectivityInformation,

  /// NRP resource ID.
  final pulumi.Input<String?>? id,

  /// Remote private link service connection state
  final pulumi.Input<PrivateLinkServiceConnectionState?>?
  remotePrivateLinkServiceConnectionState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupConnectivityInformation':
          ?pulumi.Input.mapOptionalInputValue<
            List<GroupConnectivityInformation>,
            List<Map<String, dynamic>>
          >(
            groupConnectivityInformation,
            (value) =>
                pulumi.Input.encodeList<
                  GroupConnectivityInformation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'remotePrivateLinkServiceConnectionState':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateLinkServiceConnectionState,
            Map<String, dynamic>
          >(remotePrivateLinkServiceConnectionState, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupConnectivityInformation: pulumi.decodeOptionalInput(
        map['groupConnectivityInformation'],
        (value) => pulumi.decodeObjectList(
          value,
          GroupConnectivityInformation.fromMap,
        ),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      remotePrivateLinkServiceConnectionState: pulumi.decodeOptionalObjectInput(
        map['remotePrivateLinkServiceConnectionState'],
        PrivateLinkServiceConnectionState.fromMap,
      ),
    );
  }
}
