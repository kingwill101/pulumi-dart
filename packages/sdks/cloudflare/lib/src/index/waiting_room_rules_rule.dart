// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WaitingRoomRulesRule({
  /// The action to take when the expression matches.
  /// Available values: "bypass*waiting*room".
  required final pulumi.Input<String> action,

  /// The description of the rule.
  final pulumi.Input<String?>? description,

  /// When set to true, the rule is enabled.
  final pulumi.Input<bool?>? enabled,

  /// Criteria defining when there is a match for the current rule.
  required final pulumi.Input<String> expression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'description': ?description,
      'enabled': ?enabled,
      'expression': expression,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
    );
  }
}
