// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vault_private_endpoint_connection_response.dart';

/// Information to be stored in Vault properties as an element of privateEndpointConnections List.
class const PrivateEndpointConnectionVaultPropertiesResponse({
  /// Format of id subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.[Service]/{resource}/{resourceName}/privateEndpointConnections/{connectionName}.
  required final pulumi.Input<String> id,

  /// The location of the private Endpoint connection
  required final pulumi.Input<String> location,

  /// The name of the private Endpoint Connection
  required final pulumi.Input<String> name,

  /// Private Endpoint Connection Response Properties.
  required final pulumi.Input<VaultPrivateEndpointConnectionResponse>
  properties,

  /// The type, which will be of the format, Microsoft.RecoveryServices/vaults/privateEndpointConnections
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'location': location,
      'name': name,
      'properties':
          pulumi.Input.mapInputValue<
            VaultPrivateEndpointConnectionResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        VaultPrivateEndpointConnectionResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
