// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_rule_group_rules_source_stateless_rules_and_custom_actions_custom_action_action_definition_publish_metric_action_dimension.dart';

class const RuleGroupRuleGroupRulesSourceStatelessRulesAndCustomActionsCustomActionActionDefinitionPublishMetricAction({
  /// Set of configuration blocks containing the dimension settings to use for Amazon CloudWatch custom metrics. See `dimension` below for details.
  required final pulumi.Input<
    List<
      RuleGroupRuleGroupRulesSourceStatelessRulesAndCustomActionsCustomActionActionDefinitionPublishMetricActionDimension
    >
  >
  dimensions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions':
          pulumi.Input.mapInputValue<
            List<
              RuleGroupRuleGroupRulesSourceStatelessRulesAndCustomActionsCustomActionActionDefinitionPublishMetricActionDimension
            >,
            List<Map<String, dynamic>>
          >(
            dimensions,
            (value) =>
                pulumi.Input.encodeList<
                  RuleGroupRuleGroupRulesSourceStatelessRulesAndCustomActionsCustomActionActionDefinitionPublishMetricActionDimension,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimensions: pulumi.decodeInput(
        map['dimensions'],
        (value) => pulumi.decodeObjectList(
          value,
          RuleGroupRuleGroupRulesSourceStatelessRulesAndCustomActionsCustomActionActionDefinitionPublishMetricActionDimension
              .fromMap,
        ),
      ),
    );
  }
}
