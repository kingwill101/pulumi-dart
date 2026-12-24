// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Parameters of a script block.
class const ScriptActivityParameterResponse({
  /// The direction of the parameter.
  final pulumi.Input<String?>? direction,

  /// The name of the parameter. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? name,

  /// The size of the output direction parameter.
  final pulumi.Input<int?>? size,

  /// The type of the parameter.
  final pulumi.Input<String?>? type,

  /// The value of the parameter. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': ?direction,
      'name': ?name,
      'size': ?size,
      'type': ?type,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], (value) => value),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeInt),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], (value) => value),
    );
  }
}
