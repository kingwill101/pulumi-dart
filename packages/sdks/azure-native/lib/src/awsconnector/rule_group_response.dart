// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reference_sets_response.dart';
import 'rule_variables_response.dart';
import 'rules_source_response.dart';
import 'stateful_rule_options_response.dart';

/// Definition of RuleGroup
class const RuleGroupResponse({
  /// Property referenceSets
  final pulumi.Input<ReferenceSetsResponse?>? referenceSets,

  /// Property ruleVariables
  final pulumi.Input<RuleVariablesResponse?>? ruleVariables,

  /// Property rulesSource
  final pulumi.Input<RulesSourceResponse?>? rulesSource,

  /// Property statefulRuleOptions
  final pulumi.Input<StatefulRuleOptionsResponse?>? statefulRuleOptions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'referenceSets':
          ?pulumi.Input.mapOptionalInputValue<
            ReferenceSetsResponse,
            Map<String, dynamic>
          >(referenceSets, (value) => value.toMap()),
      'ruleVariables':
          ?pulumi.Input.mapOptionalInputValue<
            RuleVariablesResponse,
            Map<String, dynamic>
          >(ruleVariables, (value) => value.toMap()),
      'rulesSource':
          ?pulumi.Input.mapOptionalInputValue<
            RulesSourceResponse,
            Map<String, dynamic>
          >(rulesSource, (value) => value.toMap()),
      'statefulRuleOptions':
          ?pulumi.Input.mapOptionalInputValue<
            StatefulRuleOptionsResponse,
            Map<String, dynamic>
          >(statefulRuleOptions, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      referenceSets: pulumi.decodeOptionalObjectInput(
        map['referenceSets'],
        ReferenceSetsResponse.fromMap,
      ),
      ruleVariables: pulumi.decodeOptionalObjectInput(
        map['ruleVariables'],
        RuleVariablesResponse.fromMap,
      ),
      rulesSource: pulumi.decodeOptionalObjectInput(
        map['rulesSource'],
        RulesSourceResponse.fromMap,
      ),
      statefulRuleOptions: pulumi.decodeOptionalObjectInput(
        map['statefulRuleOptions'],
        StatefulRuleOptionsResponse.fromMap,
      ),
    );
  }
}
