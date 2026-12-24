// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// JsonArrayMapper destination field used to describe the field to which the parsed output will be written.
class JsonMapperDestinationFieldResponse {
  /// Define the destination's element. The element is the body or the attributes of the message, to which the json array mapper will write the output map.
  final pulumi.Input<String?>? destination;

  /// Define a destination field name under the given element. Leaving this empty, means the root of the element. In case element=attributes and fieldName is empty, the object's attributes themselves will contain the key value output pairs.
  final pulumi.Input<String?>? fieldName;

  /// Creates a new [JsonMapperDestinationFieldResponse].
  /// [destination] Define the destination's element. The element is the body or the attributes of the message, to which the json array mapper will write the output map.
  /// [fieldName] Define a destination field name under the given element. Leaving this empty, means the root of the element. In case element=attributes and fieldName is empty, the object's attributes themselves will contain the key value output pairs.
  new({pulumi.Input<String?>? destination, this.fieldName})
    : destination = destination ?? pulumi.Input.fromValue('attributes');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destination': ?destination,
      'fieldName': ?fieldName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destination: pulumi.decodeOptionalInput(
        map['destination'],
        pulumi.decodeString,
      ),
      fieldName: pulumi.decodeOptionalInput(
        map['fieldName'],
        pulumi.decodeString,
      ),
    );
  }
}
