// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_scope.dart';

/// Defines the scope of the managed rules.
class const ManagedRuleSetScope({
  /// List of rule group scopes.
  final pulumi.Input<List<RuleGroupScope>?>? ruleGroupScopes,

  /// Defines the rule set type.
  /// Examples: DefaultRuleSet, Microsoft_DefaultRuleSet,
  /// Microsoft_BotManagerRuleSet, Microsoft_HTTPDDoSRuleSet, BotProtection
  required final pulumi.Input<String> ruleSetType,

  /// Defines the version of the rule set.
  required final pulumi.Input<String> ruleSetVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ruleGroupScopes':
          ?pulumi.Input.mapOptionalInputValue<
            List<RuleGroupScope>,
            List<Map<String, dynamic>>
          >(
            ruleGroupScopes,
            (value) =>
                pulumi.Input.encodeList<RuleGroupScope, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'ruleSetType': ruleSetType,
      'ruleSetVersion': ruleSetVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ruleGroupScopes: pulumi.decodeOptionalInput(
        map['ruleGroupScopes'],
        (value) => pulumi.decodeObjectList(value, RuleGroupScope.fromMap),
      ),
      ruleSetType: pulumi.decodeInput(map['ruleSetType'], pulumi.decodeString),
      ruleSetVersion: pulumi.decodeInput(
        map['ruleSetVersion'],
        pulumi.decodeString,
      ),
    );
  }
}
