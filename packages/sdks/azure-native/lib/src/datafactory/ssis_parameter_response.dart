// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Ssis parameter.
class const SsisParameterResponse({
  /// Parameter type.
  final pulumi.Input<String?>? dataType,

  /// Default value of parameter.
  final pulumi.Input<String?>? defaultValue,

  /// Parameter description.
  final pulumi.Input<String?>? description,

  /// Design default value of parameter.
  final pulumi.Input<String?>? designDefaultValue,

  /// Parameter id.
  final pulumi.Input<double?>? id,

  /// Parameter name.
  final pulumi.Input<String?>? name,

  /// Whether parameter is required.
  final pulumi.Input<bool?>? required,

  /// Whether parameter is sensitive.
  final pulumi.Input<bool?>? sensitive,

  /// Default sensitive value of parameter.
  final pulumi.Input<String?>? sensitiveDefaultValue,

  /// Parameter value set.
  final pulumi.Input<bool?>? valueSet,

  /// Parameter value type.
  final pulumi.Input<String?>? valueType,

  /// Parameter reference variable.
  final pulumi.Input<String?>? variable,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataType': ?dataType,
      'defaultValue': ?defaultValue,
      'description': ?description,
      'designDefaultValue': ?designDefaultValue,
      'id': ?id,
      'name': ?name,
      'required': ?required,
      'sensitive': ?sensitive,
      'sensitiveDefaultValue': ?sensitiveDefaultValue,
      'valueSet': ?valueSet,
      'valueType': ?valueType,
      'variable': ?variable,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataType: pulumi.decodeOptionalInput(
        map['dataType'],
        pulumi.decodeString,
      ),
      defaultValue: pulumi.decodeOptionalInput(
        map['defaultValue'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      designDefaultValue: pulumi.decodeOptionalInput(
        map['designDefaultValue'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeNumber),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      required: pulumi.decodeOptionalInput(map['required'], pulumi.decodeBool),
      sensitive: pulumi.decodeOptionalInput(
        map['sensitive'],
        pulumi.decodeBool,
      ),
      sensitiveDefaultValue: pulumi.decodeOptionalInput(
        map['sensitiveDefaultValue'],
        pulumi.decodeString,
      ),
      valueSet: pulumi.decodeOptionalInput(map['valueSet'], pulumi.decodeBool),
      valueType: pulumi.decodeOptionalInput(
        map['valueType'],
        pulumi.decodeString,
      ),
      variable: pulumi.decodeOptionalInput(
        map['variable'],
        pulumi.decodeString,
      ),
    );
  }
}
