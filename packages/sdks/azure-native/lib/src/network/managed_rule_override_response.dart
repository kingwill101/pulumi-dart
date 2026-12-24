// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines a managed rule group override setting.
class const ManagedRuleOverrideResponse({
  /// Describes the override action to be applied when rule matches.
  final pulumi.Input<String?>? action,

  /// Identifier for the managed rule.
  required final pulumi.Input<String> ruleId,

  /// Describes the override sensitivity to be applied when rule matches.
  final pulumi.Input<String?>? sensitivity,

  /// The state of the managed rule. Defaults to Disabled if not specified.
  final pulumi.Input<String?>? state,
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
      action: pulumi.decodeOptionalInput(map['action'], pulumi.decodeString),
      ruleId: pulumi.decodeInput(map['ruleId'], pulumi.decodeString),
      sensitivity: pulumi.decodeOptionalInput(
        map['sensitivity'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
