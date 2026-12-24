// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint_connection_properties.dart';

/// The private endpoint connection of a provisioning service
class const PrivateEndpointConnection({
  /// The properties of a private endpoint connection
  required final pulumi.Input<PrivateEndpointConnectionProperties> properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          pulumi.Input.mapInputValue<
            PrivateEndpointConnectionProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeObjectInput(
        map['properties'],
        PrivateEndpointConnectionProperties.fromMap,
      ),
    );
  }
}
