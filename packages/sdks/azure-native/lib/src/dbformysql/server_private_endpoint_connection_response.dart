// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'server_private_endpoint_connection_properties_response.dart';

/// A private endpoint connection under a server
class const ServerPrivateEndpointConnectionResponse({
  /// Resource Id of the private endpoint connection.
  required final pulumi.Input<String> id,

  /// Private endpoint connection properties
  required final pulumi.Input<ServerPrivateEndpointConnectionPropertiesResponse>
  properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'properties':
          pulumi.Input.mapInputValue<
            ServerPrivateEndpointConnectionPropertiesResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        ServerPrivateEndpointConnectionPropertiesResponse.fromMap,
      ),
    );
  }
}
