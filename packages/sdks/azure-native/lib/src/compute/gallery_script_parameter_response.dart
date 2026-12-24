// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The definition of a parameter that can be passed to a script of a Gallery Script Version.
class const GalleryScriptParameterResponse({
  /// The default value of the parameter, only applies to string types.
  final pulumi.Input<String?>? defaultValue,

  /// A description to help users understand what this parameter means
  final pulumi.Input<String?>? description,

  /// A list of permissible values. Only applicable values are from 'enum' values defined in 'GalleryScriptParameter'.
  final pulumi.Input<List<String>?>? enumValues,

  /// The minimum value of parameter.
  final pulumi.Input<String?>? maxValue,

  /// The minimum value of parameter.
  final pulumi.Input<String?>? minValue,

  /// The name of the parameter.
  required final pulumi.Input<String> name,

  /// Indicates whether this parameter must be passed.
  final pulumi.Input<bool?>? required,

  /// Specifies the type of the Gallery Script parameter. Possible values are: String, Int, Double, Boolean, Enum
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultValue': ?defaultValue,
      'description': ?description,
      'enumValues': ?enumValues,
      'maxValue': ?maxValue,
      'minValue': ?minValue,
      'name': name,
      'required': ?required,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultValue: pulumi.decodeOptionalInput(
        map['defaultValue'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enumValues: pulumi.decodeOptionalInput(
        map['enumValues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxValue: pulumi.decodeOptionalInput(
        map['maxValue'],
        pulumi.decodeString,
      ),
      minValue: pulumi.decodeOptionalInput(
        map['minValue'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      required: pulumi.decodeOptionalInput(map['required'], pulumi.decodeBool),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
