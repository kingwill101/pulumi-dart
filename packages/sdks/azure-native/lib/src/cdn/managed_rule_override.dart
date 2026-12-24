// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines a managed rule group override setting.
class const ManagedRuleOverride({
  /// Describes the override action to be applied when rule matches.
  final pulumi.Input<dynamic>? action,

  /// Describes if the managed rule is in enabled or disabled state. Defaults to Disabled if not specified.
  final pulumi.Input<dynamic>? enabledState,

  /// Identifier for the managed rule.
  required final pulumi.Input<String> ruleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'enabledState': ?enabledState,
      'ruleId': ruleId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], (value) => value),
      enabledState: pulumi.decodeOptionalInput(
        map['enabledState'],
        (value) => value,
      ),
      ruleId: pulumi.decodeInput(map['ruleId'], pulumi.decodeString),
    );
  }
}
