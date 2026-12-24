// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_contributor_managed_insight_rules_managed_rule_rule_state.dart';

class const GetContributorManagedInsightRulesManagedRule({
  /// ARN of an Amazon Web Services resource that has managed Contributor Insights rules.
  required final pulumi.Input<String> resourceArn,

  /// Describes the state of a managed rule. If the rule is enabled, it contains information about the Contributor Insights rule that contains information about the related Amazon Web Services resource. See `ruleState reference` below for details.
  required final pulumi.Input<
    List<GetContributorManagedInsightRulesManagedRuleRuleState>
  >
  ruleStates,

  /// Template name for the managed rule. Used to enable managed rules using `PutManagedInsightRules`.
  required final pulumi.Input<String> templateName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceArn': resourceArn,
      'ruleStates':
          pulumi.Input.mapInputValue<
            List<GetContributorManagedInsightRulesManagedRuleRuleState>,
            List<Map<String, dynamic>>
          >(
            ruleStates,
            (value) =>
                pulumi.Input.encodeList<
                  GetContributorManagedInsightRulesManagedRuleRuleState,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'templateName': templateName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceArn: pulumi.decodeInput(map['resourceArn'], pulumi.decodeString),
      ruleStates: pulumi.decodeInput(
        map['ruleStates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetContributorManagedInsightRulesManagedRuleRuleState.fromMap,
        ),
      ),
      templateName: pulumi.decodeInput(
        map['templateName'],
        pulumi.decodeString,
      ),
    );
  }
}
