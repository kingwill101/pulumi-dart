// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines a managed rule group override setting.
class const ManagedRuleOverride({
  /// Describes the override action to be applied when rule matches.
  final pulumi.Input<dynamic>? action,

  /// Identifier for the managed rule.
  required final pulumi.Input<String> ruleId,

  /// Describes the override sensitivity to be applied when rule matches.
  final pulumi.Input<dynamic>? sensitivity,

  /// The state of the managed rule. Defaults to Disabled if not specified.
  final pulumi.Input<dynamic>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'ruleId': ruleId,
      'sensitivity': ?sensitivity,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], (value) => value),
      ruleId: pulumi.decodeInput(map['ruleId'], pulumi.decodeString),
      sensitivity: pulumi.decodeOptionalInput(
        map['sensitivity'],
        (value) => value,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
    );
  }
}
