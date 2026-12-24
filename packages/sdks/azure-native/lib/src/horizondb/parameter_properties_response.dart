// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of a HorizonDB parameters.
class const ParameterPropertiesResponse({
  /// The allowed values for the parameter.
  required final pulumi.Input<String> allowedValues,

  /// The data type of the parameter.
  required final pulumi.Input<String> dataType,

  /// The description of the parameter.
  required final pulumi.Input<String> description,

  /// Link to parameter documentation.
  required final pulumi.Input<String> documentationLink,

  /// Whether the parameter can be changed dynamically.
  required final pulumi.Input<bool> isDynamic,

  /// Whether the parameter is a read-only parameter.
  required final pulumi.Input<bool> isReadOnly,

  /// The name of the parameter.
  final pulumi.Input<String?>? name,

  /// The unit of measurement for the parameter.
  required final pulumi.Input<String> unit,

  /// The value of the configuration.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedValues': allowedValues,
      'dataType': dataType,
      'description': description,
      'documentationLink': documentationLink,
      'isDynamic': isDynamic,
      'isReadOnly': isReadOnly,
      'name': ?name,
      'unit': unit,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedValues: pulumi.decodeInput(
        map['allowedValues'],
        pulumi.decodeString,
      ),
      dataType: pulumi.decodeInput(map['dataType'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      documentationLink: pulumi.decodeInput(
        map['documentationLink'],
        pulumi.decodeString,
      ),
      isDynamic: pulumi.decodeInput(map['isDynamic'], pulumi.decodeBool),
      isReadOnly: pulumi.decodeInput(map['isReadOnly'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      unit: pulumi.decodeInput(map['unit'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
