// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Ssis variable.
class const SsisVariableResponse({
  /// Variable type.
  final pulumi.Input<String?>? dataType,

  /// Variable description.
  final pulumi.Input<String?>? description,

  /// Variable id.
  final pulumi.Input<double?>? id,

  /// Variable name.
  final pulumi.Input<String?>? name,

  /// Whether variable is sensitive.
  final pulumi.Input<bool?>? sensitive,

  /// Variable sensitive value.
  final pulumi.Input<String?>? sensitiveValue,

  /// Variable value.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataType': ?dataType,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'sensitive': ?sensitive,
      'sensitiveValue': ?sensitiveValue,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataType: pulumi.decodeOptionalInput(
        map['dataType'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeNumber),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      sensitive: pulumi.decodeOptionalInput(
        map['sensitive'],
        pulumi.decodeBool,
      ),
      sensitiveValue: pulumi.decodeOptionalInput(
        map['sensitiveValue'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
