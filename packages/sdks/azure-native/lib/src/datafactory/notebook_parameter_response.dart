// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Notebook parameter.
class const NotebookParameterResponse({
  /// Notebook parameter type.
  final pulumi.Input<String?>? type,

  /// Notebook parameter value. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': ?type, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], (value) => value),
    );
  }
}
