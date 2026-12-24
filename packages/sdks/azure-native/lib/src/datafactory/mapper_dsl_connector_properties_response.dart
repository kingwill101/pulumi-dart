// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Connector properties of a CDC table in terms of name / value pairs.
class const MapperDslConnectorPropertiesResponse({
  /// Name of the property.
  final pulumi.Input<String?>? name,

  /// Value of the property.
  final pulumi.Input<dynamic>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], (value) => value),
    );
  }
}
