// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SafetyRuleRuleConfig({
  /// Logical negation of the rule.
  required final pulumi.Input<bool> inverted,

  /// Number of controls that must be set when you specify an `ATLEAST` type rule.
  required final pulumi.Input<int> threshold,

  /// Rule type. Valid values are `ATLEAST`, `AND`, and `OR`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inverted': inverted,
      'threshold': threshold,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inverted: pulumi.decodeInput(map['inverted'], pulumi.decodeBool),
      threshold: pulumi.decodeInput(map['threshold'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
