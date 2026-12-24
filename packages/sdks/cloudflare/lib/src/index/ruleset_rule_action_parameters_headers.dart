// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RulesetRuleActionParametersHeaders({
  /// An expression that evaluates to a value for the header.
  final pulumi.Input<String?>? expression,

  /// The operation to perform on the header.
  /// Available values: "add", "set", "remove".
  required final pulumi.Input<String> operation,

  /// A static value for the header.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expression': ?expression,
      'operation': operation,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expression: pulumi.decodeOptionalInput(
        map['expression'],
        pulumi.decodeString,
      ),
      operation: pulumi.decodeInput(map['operation'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
