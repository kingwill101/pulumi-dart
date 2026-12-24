// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint_response.dart';
import 'private_link_service_connection_state_response.dart';
import 'system_data_response.dart';

/// The private endpoint connection.
class const PrivateEndpointConnectionResponse({
  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  required final pulumi.Input<String> id,

  /// The link identifier.
  required final pulumi.Input<String> linkIdentifier,

  /// The name of the resource
  required final pulumi.Input<String> name,

  /// The private endpoint of the private endpoint connection
  required final pulumi.Input<PrivateEndpointResponse> privateEndpoint,

  /// The private link service connection state.
  required final pulumi.Input<PrivateLinkServiceConnectionStateResponse>
  privateLinkServiceConnectionState,

  /// The provisioning state, which only appears in the response.
  required final pulumi.Input<String> provisioningState,

  /// Metadata pertaining to creation and last modification of the resource.
  required final pulumi.Input<SystemDataResponse> systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'linkIdentifier': linkIdentifier,
      'name': name,
      'privateEndpoint':
          pulumi.Input.mapInputValue<
            PrivateEndpointResponse,
            Map<String, dynamic>
          >(privateEndpoint, (value) => value.toMap()),
      'privateLinkServiceConnectionState':
          pulumi.Input.mapInputValue<
            PrivateLinkServiceConnectionStateResponse,
            Map<String, dynamic>
          >(privateLinkServiceConnectionState, (value) => value.toMap()),
      'provisioningState': provisioningState,
      'systemData':
          pulumi.Input.mapInputValue<SystemDataResponse, Map<String, dynamic>>(
            systemData,
            (value) => value.toMap(),
          ),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      linkIdentifier: pulumi.decodeInput(
        map['linkIdentifier'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      privateEndpoint: pulumi.decodeObjectInput(
        map['privateEndpoint'],
        PrivateEndpointResponse.fromMap,
      ),
      privateLinkServiceConnectionState: pulumi.decodeObjectInput(
        map['privateLinkServiceConnectionState'],
        PrivateLinkServiceConnectionStateResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeObjectInput(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
