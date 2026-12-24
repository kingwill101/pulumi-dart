// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DocumentParameter({
  /// If specified, the default values for the parameters. Parameters without a default value are required. Parameters with a default value are optional.
  final pulumi.Input<String?>? defaultValue,

  /// A description of what the parameter does, how to use it, the default value, and whether or not the parameter is optional.
  final pulumi.Input<String?>? description,

  /// The name of the document.
  final pulumi.Input<String?>? name,

  /// The type of parameter. Valid values: `String`, `StringList`.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultValue': ?defaultValue,
      'description': ?description,
      'name': ?name,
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
