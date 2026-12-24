// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_rule_exclusion.dart';

/// Defines a managed rule group override setting.
class const ManagedRuleOverride({
  /// Describes the override action to be applied when rule matches.
  final pulumi.Input<dynamic>? action,

  /// Describes if the managed rule is in enabled or disabled state. Defaults to Disabled if not specified.
  final pulumi.Input<dynamic>? enabledState,

  /// Describes the exclusions that are applied to this specific rule.
  final pulumi.Input<List<ManagedRuleExclusion>?>? exclusions,

  /// Identifier for the managed rule.
  required final pulumi.Input<String> ruleId,

  /// Describes the override sensitivity to be applied when rule matches.
  final pulumi.Input<dynamic>? sensitivity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action,
      'enabledState': ?enabledState,
      'exclusions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagedRuleExclusion>,
            List<Map<String, dynamic>>
          >(
            exclusions,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedRuleExclusion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ruleId': ruleId,
      'sensitivity': ?sensitivity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalInput(map['action'], (value) => value),
      enabledState: pulumi.decodeOptionalInput(
        map['enabledState'],
        (value) => value,
      ),
      exclusions: pulumi.decodeOptionalInput(
        map['exclusions'],
        (value) => pulumi.decodeObjectList(value, ManagedRuleExclusion.fromMap),
      ),
      ruleId: pulumi.decodeInput(map['ruleId'], pulumi.decodeString),
      sensitivity: pulumi.decodeOptionalInput(
        map['sensitivity'],
        (value) => value,
      ),
    );
  }
}
