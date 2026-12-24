// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint_connection_properties_response.dart';
import 'system_data_response.dart';

/// REST model used to encapsulate the user visible state of a PrivateEndpoint.
class const PrivateEndpointConnectionMigrateProjectsControllerMigrateProjectResponse({
  /// Gets the tag for optimistic concurrency control.
  required final pulumi.Input<String> eTag,

  /// Relative URL to get this Sites.
  required final pulumi.Input<String> id,

  /// Gets the name of the resource.
  required final pulumi.Input<String> name,

  /// Gets the properties of the object.
  required final pulumi.Input<PrivateEndpointConnectionPropertiesResponse>
  properties,

  /// Metadata pertaining to creation and last modification of the resource.
  required final pulumi.Input<SystemDataResponse> systemData,

  /// Gets the resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eTag': eTag,
      'id': id,
      'name': name,
      'properties':
          pulumi.Input.mapInputValue<
            PrivateEndpointConnectionPropertiesResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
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
      eTag: pulumi.decodeInput(map['eTag'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        PrivateEndpointConnectionPropertiesResponse.fromMap,
      ),
      systemData: pulumi.decodeObjectInput(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
