// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'arm_id_wrapper_response.dart';
import 'private_link_connection_state_response.dart';

/// A remote private endpoint connection
class const RemotePrivateEndpointConnectionResponse({
  /// Resource Id.
  required final pulumi.Input<String> id,

  /// Private IPAddresses mapped to the remote private endpoint
  final pulumi.Input<List<String>?>? ipAddresses,

  /// Kind of resource.
  final pulumi.Input<String?>? kind,

  /// Resource Name.
  required final pulumi.Input<String> name,

  /// PrivateEndpoint of a remote private endpoint connection
  final pulumi.Input<ArmIdWrapperResponse?>? privateEndpoint,

  /// The state of a private link connection
  final pulumi.Input<PrivateLinkConnectionStateResponse?>?
  privateLinkServiceConnectionState,
  required final pulumi.Input<String> provisioningState,

  /// Resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'ipAddresses': ?ipAddresses,
      'kind': ?kind,
      'name': name,
      'privateEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            ArmIdWrapperResponse,
            Map<String, dynamic>
          >(privateEndpoint, (value) => value.toMap()),
      'privateLinkServiceConnectionState':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateLinkConnectionStateResponse,
            Map<String, dynamic>
          >(privateLinkServiceConnectionState, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      ipAddresses: pulumi.decodeOptionalInput(
        map['ipAddresses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      privateEndpoint: pulumi.decodeOptionalObjectInput(
        map['privateEndpoint'],
        ArmIdWrapperResponse.fromMap,
      ),
      privateLinkServiceConnectionState: pulumi.decodeOptionalObjectInput(
        map['privateLinkServiceConnectionState'],
        PrivateLinkConnectionStateResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
