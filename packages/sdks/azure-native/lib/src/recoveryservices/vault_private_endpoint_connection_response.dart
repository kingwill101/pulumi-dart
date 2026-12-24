// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint_vault_response.dart';
import 'vault_private_link_service_connection_state_response.dart';

/// Private Endpoint Connection Response Properties.
class const VaultPrivateEndpointConnectionResponse({
  /// Group Ids for the Private Endpoint
  final pulumi.Input<List<String>?>? groupIds,

  /// The Private Endpoint network resource that is linked to the Private Endpoint connection.
  required final pulumi.Input<PrivateEndpointVaultResponse> privateEndpoint,

  /// Gets or sets private link service connection state.
  required final pulumi.Input<VaultPrivateLinkServiceConnectionStateResponse>
  privateLinkServiceConnectionState,

  /// Gets or sets provisioning state of the private endpoint connection.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupIds': ?groupIds,
      'privateEndpoint':
          pulumi.Input.mapInputValue<
            PrivateEndpointVaultResponse,
            Map<String, dynamic>
          >(privateEndpoint, (value) => value.toMap()),
      'privateLinkServiceConnectionState':
          pulumi.Input.mapInputValue<
            VaultPrivateLinkServiceConnectionStateResponse,
            Map<String, dynamic>
          >(privateLinkServiceConnectionState, (value) => value.toMap()),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupIds: pulumi.decodeOptionalInput(
        map['groupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      privateEndpoint: pulumi.decodeObjectInput(
        map['privateEndpoint'],
        PrivateEndpointVaultResponse.fromMap,
      ),
      privateLinkServiceConnectionState: pulumi.decodeObjectInput(
        map['privateLinkServiceConnectionState'],
        VaultPrivateLinkServiceConnectionStateResponse.fromMap,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
