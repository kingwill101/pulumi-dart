// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reference_sets.dart';
import 'rule_variables.dart';
import 'rules_source.dart';
import 'stateful_rule_options.dart';

/// Definition of RuleGroup
class const RuleGroup({
  /// Property referenceSets
  final pulumi.Input<ReferenceSets?>? referenceSets,

  /// Property ruleVariables
  final pulumi.Input<RuleVariables?>? ruleVariables,

  /// Property rulesSource
  final pulumi.Input<RulesSource?>? rulesSource,

  /// Property statefulRuleOptions
  final pulumi.Input<StatefulRuleOptions?>? statefulRuleOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'referenceSets':
          ?pulumi.Input.mapOptionalInputValue<
            ReferenceSets,
            Map<String, dynamic>
          >(referenceSets, (value) => value.toMap()),
      'ruleVariables':
          ?pulumi.Input.mapOptionalInputValue<
            RuleVariables,
            Map<String, dynamic>
          >(ruleVariables, (value) => value.toMap()),
      'rulesSource':
          ?pulumi.Input.mapOptionalInputValue<
            RulesSource,
            Map<String, dynamic>
          >(rulesSource, (value) => value.toMap()),
      'statefulRuleOptions':
          ?pulumi.Input.mapOptionalInputValue<
            StatefulRuleOptions,
            Map<String, dynamic>
          >(statefulRuleOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      referenceSets: pulumi.decodeOptionalObjectInput(
        map['referenceSets'],
        ReferenceSets.fromMap,
      ),
      ruleVariables: pulumi.decodeOptionalObjectInput(
        map['ruleVariables'],
        RuleVariables.fromMap,
      ),
      rulesSource: pulumi.decodeOptionalObjectInput(
        map['rulesSource'],
        RulesSource.fromMap,
      ),
      statefulRuleOptions: pulumi.decodeOptionalObjectInput(
        map['statefulRuleOptions'],
        StatefulRuleOptions.fromMap,
      ),
    );
  }
}
