// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_properties.dart';

/// The private endpoint connection of a Digital Twin.
class const PrivateEndpointConnection({
  /// The connection properties.
  required final pulumi.Input<ConnectionProperties> properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          pulumi.Input.mapInputValue<
            ConnectionProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeObjectInput(
        map['properties'],
        ConnectionProperties.fromMap,
      ),
    );
  }
}
