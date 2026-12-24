// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_state_properties_response.dart';

/// Properties of a managed private endpoint
class const ManagedPrivateEndpointResponse({
  /// The managed private endpoint connection state
  final pulumi.Input<ConnectionStatePropertiesResponse?>? connectionState,

  /// Fully qualified domain names
  final pulumi.Input<List<String>?>? fqdns,

  /// The groupId to which the managed private endpoint is created
  final pulumi.Input<String?>? groupId,

  /// Denotes whether the managed private endpoint is reserved
  required final pulumi.Input<bool> isReserved,

  /// The ARM resource ID of the resource to which the managed private endpoint is created
  final pulumi.Input<String?>? privateLinkResourceId,

  /// The managed private endpoint provisioning state
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionState':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionStatePropertiesResponse,
            Map<String, dynamic>
          >(connectionState, (value) => value.toMap()),
      'fqdns': ?fqdns,
      'groupId': ?groupId,
      'isReserved': isReserved,
      'privateLinkResourceId': ?privateLinkResourceId,
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionState: pulumi.decodeOptionalObjectInput(
        map['connectionState'],
        ConnectionStatePropertiesResponse.fromMap,
      ),
      fqdns: pulumi.decodeOptionalInput(
        map['fqdns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      groupId: pulumi.decodeOptionalInput(map['groupId'], pulumi.decodeString),
      isReserved: pulumi.decodeInput(map['isReserved'], pulumi.decodeBool),
      privateLinkResourceId: pulumi.decodeOptionalInput(
        map['privateLinkResourceId'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
