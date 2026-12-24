// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint_connection_properties_response.dart';

/// A private endpoint connection under a server
class const ServerPrivateEndpointConnectionResponse({
  /// Resource ID.
  required final pulumi.Input<String> id,

  /// Private endpoint connection properties
  required final pulumi.Input<PrivateEndpointConnectionPropertiesResponse>
  properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'properties':
          pulumi.Input.mapInputValue<
            PrivateEndpointConnectionPropertiesResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        PrivateEndpointConnectionPropertiesResponse.fromMap,
      ),
    );
  }
}
