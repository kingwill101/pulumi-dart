// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'arm_id_wrapper_response.dart';
import 'private_link_service_connection_state_response.dart';

/// Remote Private Endpoint Connection resource.
class const RemotePrivateEndpointConnectionWrapperResponse({
  /// All the Group ids.
  required final pulumi.Input<List<String>> groupIds,

  /// Private Endpoint connection resource id
  final pulumi.Input<String?>? id,

  /// Private Endpoint Connection Name
  final pulumi.Input<String?>? name,

  /// The resource of private end point.
  final pulumi.Input<ArmIdWrapperResponse?>? privateEndpoint,

  /// A collection of information about the state of the connection between service consumer and provider.
  required final pulumi.Input<PrivateLinkServiceConnectionStateResponse>
  privateLinkServiceConnectionState,

  /// The provisioning state of the private endpoint connection resource.
  required final pulumi.Input<String> provisioningState,

  /// Private Endpoint Connection Resource Type
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupIds': groupIds,
      'id': ?id,
      'name': ?name,
      'privateEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            ArmIdWrapperResponse,
            Map<String, dynamic>
          >(privateEndpoint, (value) => value.toMap()),
      'privateLinkServiceConnectionState':
          pulumi.Input.mapInputValue<
            PrivateLinkServiceConnectionStateResponse,
            Map<String, dynamic>
          >(privateLinkServiceConnectionState, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupIds: pulumi.decodeInput(
        map['groupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateEndpoint: pulumi.decodeOptionalObjectInput(
        map['privateEndpoint'],
        ArmIdWrapperResponse.fromMap,
      ),
      privateLinkServiceConnectionState: pulumi.decodeObjectInput(
        map['privateLinkServiceConnectionState'],
        PrivateLinkServiceConnectionStateResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
