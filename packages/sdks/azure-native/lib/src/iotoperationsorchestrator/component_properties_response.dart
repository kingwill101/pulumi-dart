// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines a desired runtime component.
class const ComponentPropertiesResponse({
  /// Component dependencies.
  final pulumi.Input<List<String>?>? dependencies,

  /// Name of the component.
  required final pulumi.Input<String> name,

  /// Properties of the component.
  final pulumi.Input<dynamic>? properties,

  /// Component type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dependencies': ?dependencies,
      'name': name,
      'properties': ?properties,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dependencies: pulumi.decodeOptionalInput(
        map['dependencies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
