// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_link_service_connection_state_response.dart';
import 'resource_id_response.dart';

class const PrivateEndpointConnectionPropertiesResponse({
  required final pulumi.Input<ResourceIdResponse> privateEndpoint,
  final pulumi.Input<PrivateLinkServiceConnectionStateResponse?>?
  privateLinkServiceConnectionState,
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateEndpoint':
          pulumi.Input.mapInputValue<ResourceIdResponse, Map<String, dynamic>>(
            privateEndpoint,
            (value) => value.toMap(),
          ),
      'privateLinkServiceConnectionState':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateLinkServiceConnectionStateResponse,
            Map<String, dynamic>
          >(privateLinkServiceConnectionState, (value) => value.toMap()),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateEndpoint: pulumi.decodeObjectInput(
        map['privateEndpoint'],
        ResourceIdResponse.fromMap,
      ),
      privateLinkServiceConnectionState: pulumi.decodeOptionalObjectInput(
        map['privateLinkServiceConnectionState'],
        PrivateLinkServiceConnectionStateResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
