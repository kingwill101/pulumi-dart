// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint_connection_properties_response.dart';

/// A private endpoint connection for a project.
class const PrivateEndpointConnectionProjectResponse({
  /// For optimistic concurrency control.
  final pulumi.Input<String?>? eTag,

  /// Path reference to this private endpoint endpoint connection. /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.Migrate/assessmentProjects/{projectName}/privateEndpointConnections/{privateEndpointConnectionName}
  required final pulumi.Input<String> id,

  /// Name of the private endpoint endpoint connection.
  required final pulumi.Input<String> name,

  /// Properties of the private endpoint endpoint connection.
  required final pulumi.Input<PrivateEndpointConnectionPropertiesResponse>
  properties,

  /// Type of the object = [Microsoft.Migrate/assessmentProjects/privateEndpointConnections].
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eTag': ?eTag,
      'id': id,
      'name': name,
      'properties':
          pulumi.Input.mapInputValue<
            PrivateEndpointConnectionPropertiesResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eTag: pulumi.decodeOptionalInput(map['eTag'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        PrivateEndpointConnectionPropertiesResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
