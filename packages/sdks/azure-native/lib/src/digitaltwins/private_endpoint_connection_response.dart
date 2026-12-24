// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_properties_response.dart';
import 'system_data_response.dart';

/// The private endpoint connection of a Digital Twin.
class const PrivateEndpointConnectionResponse({
  /// The resource identifier.
  required final pulumi.Input<String> id,

  /// The resource name.
  required final pulumi.Input<String> name,

  /// The connection properties.
  required final pulumi.Input<ConnectionPropertiesResponse> properties,

  /// Metadata pertaining to creation and last modification of the private endpoint connection.
  required final pulumi.Input<SystemDataResponse> systemData,

  /// The resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'properties':
          pulumi.Input.mapInputValue<
            ConnectionPropertiesResponse,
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
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        ConnectionPropertiesResponse.fromMap,
      ),
      systemData: pulumi.decodeObjectInput(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
