// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mhsmprivate_endpoint_response.dart';
import 'mhsmprivate_link_service_connection_state_response.dart';

/// Private endpoint connection item.
class const MHSMPrivateEndpointConnectionItemResponse({
  /// Modified whenever there is a change in the state of private endpoint connection.
  final pulumi.Input<String?>? etag,

  /// Id of private endpoint connection.
  final pulumi.Input<String?>? id,

  /// Properties of the private endpoint object.
  final pulumi.Input<MHSMPrivateEndpointResponse?>? privateEndpoint,

  /// Approval state of the private link connection.
  final pulumi.Input<MHSMPrivateLinkServiceConnectionStateResponse?>?
  privateLinkServiceConnectionState,

  /// Provisioning state of the private endpoint connection.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'etag': ?etag,
      'id': ?id,
      'privateEndpoint':
          ?pulumi.Input.mapOptionalInputValue<
            MHSMPrivateEndpointResponse,
            Map<String, dynamic>
          >(privateEndpoint, (value) => value.toMap()),
      'privateLinkServiceConnectionState':
          ?pulumi.Input.mapOptionalInputValue<
            MHSMPrivateLinkServiceConnectionStateResponse,
            Map<String, dynamic>
          >(privateLinkServiceConnectionState, (value) => value.toMap()),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      privateEndpoint: pulumi.decodeOptionalObjectInput(
        map['privateEndpoint'],
        MHSMPrivateEndpointResponse.fromMap,
      ),
      privateLinkServiceConnectionState: pulumi.decodeOptionalObjectInput(
        map['privateLinkServiceConnectionState'],
        MHSMPrivateLinkServiceConnectionStateResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
