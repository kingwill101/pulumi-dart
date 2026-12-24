// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint_connection_properties_response.dart';

/// The Data Model for a Private Endpoint Connection associated with a Private Link Scope
class const PrivateEndpointConnectionDataModelResponse({
  /// The ARM Resource Id of the Private Endpoint.
  required final pulumi.Input<String> id,

  /// The Name of the Private Endpoint.
  required final pulumi.Input<String> name,

  /// The Private Endpoint Connection properties.
  final pulumi.Input<PrivateEndpointConnectionPropertiesResponse?>? properties,

  /// Azure resource type
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            PrivateEndpointConnectionPropertiesResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        PrivateEndpointConnectionPropertiesResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
