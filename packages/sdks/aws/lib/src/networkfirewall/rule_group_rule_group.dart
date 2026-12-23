// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'rule_group_rule_group_reference_sets.dart';
import 'rule_group_rule_group_rule_variables.dart';
import 'rule_group_rule_group_rules_source.dart';
import 'rule_group_rule_group_stateful_rule_options.dart';

class RuleGroupRuleGroup {
  /// Configuration block that defines the IP Set References for the rule group. See `referenceSets` below for details. Please note that there can only be a maximum of 5 `referenceSets` in a `ruleGroup`. See the [AWS documentation](https://docs.aws.amazon.com/network-firewall/latest/developerguide/rule-groups-ip-set-references.html#rule-groups-ip-set-reference-limits) for details.
  final pulumi.Input<RuleGroupRuleGroupReferenceSets?>? referenceSets;
  /// Configuration block that defines additional settings available to use in the rules defined in the rule group. Can only be specified for **stateful** rule groups. See `ruleVariables` below for details.
  final pulumi.Input<RuleGroupRuleGroupRuleVariables?>? ruleVariables;
  /// Configuration block that defines the stateful or stateless rules for the rule group. See `rulesSource` below for details.
  final pulumi.Input<RuleGroupRuleGroupRulesSource> rulesSource;
  /// Configuration block that defines stateful rule options for the rule group. See `statefulRuleOptions` below for details.
  final pulumi.Input<RuleGroupRuleGroupStatefulRuleOptions?>? statefulRuleOptions;

  /// Creates a new [RuleGroupRuleGroup].
  /// [referenceSets] Configuration block that defines the IP Set References for the rule group. See `referenceSets` below for details. Please note that there can only be a maximum of 5 `referenceSets` in a `ruleGroup`. See the [AWS documentation](https://docs.aws.amazon.com/network-firewall/latest/developerguide/rule-groups-ip-set-references.html#rule-groups-ip-set-reference-limits) for details.
  /// [ruleVariables] Configuration block that defines additional settings available to use in the rules defined in the rule group. Can only be specified for **stateful** rule groups. See `ruleVariables` below for details.
  /// [rulesSource] Configuration block that defines the stateful or stateless rules for the rule group. See `rulesSource` below for details.
  /// [statefulRuleOptions] Configuration block that defines stateful rule options for the rule group. See `statefulRuleOptions` below for details.
  const RuleGroupRuleGroup({
    this.referenceSets,
    this.ruleVariables,
    required this.rulesSource,
    this.statefulRuleOptions,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'referenceSets': ?pulumi.Input.mapOptionalInputValue<RuleGroupRuleGroupReferenceSets, Map<String, dynamic>>(referenceSets, (value) => value.toMap()),
      'ruleVariables': ?pulumi.Input.mapOptionalInputValue<RuleGroupRuleGroupRuleVariables, Map<String, dynamic>>(ruleVariables, (value) => value.toMap()),
      'rulesSource': pulumi.Input.mapInputValue<RuleGroupRuleGroupRulesSource, Map<String, dynamic>>(rulesSource, (value) => value.toMap()),
      'statefulRuleOptions': ?pulumi.Input.mapOptionalInputValue<RuleGroupRuleGroupStatefulRuleOptions, Map<String, dynamic>>(statefulRuleOptions, (value) => value.toMap()),
    };
  }

  factory RuleGroupRuleGroup.fromMap(Map<String, dynamic> map) {
    return RuleGroupRuleGroup(
      referenceSets: (() { final guardedValue = map['referenceSets']; if (guardedValue == null) return null; return pulumi.Input.fromValue(RuleGroupRuleGroupReferenceSets.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      ruleVariables: (() { final guardedValue = map['ruleVariables']; if (guardedValue == null) return null; return pulumi.Input.fromValue(RuleGroupRuleGroupRuleVariables.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      rulesSource: pulumi.Input.fromValue(RuleGroupRuleGroupRulesSource.fromMap((map['rulesSource']! as Map).cast<String, dynamic>())),
      statefulRuleOptions: (() { final guardedValue = map['statefulRuleOptions']; if (guardedValue == null) return null; return pulumi.Input.fromValue(RuleGroupRuleGroupStatefulRuleOptions.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
    );
  }
}
