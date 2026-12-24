// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudwatch_contributor_insight_rule_contributor_insight_rule_args_doc}
/// The set of arguments for ContributorInsightRule.
/// {@endtemplate}
/// {@macro pulumi_cloudwatch_contributor_insight_rule_contributor_insight_rule_args_doc}
class const ContributorInsightRuleArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Definition of the rule, as a JSON object. For details on the valid syntax, see [Contributor Insights Rule Syntax](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/ContributorInsights-RuleSyntax.html).
  required final pulumi.Input<String> ruleDefinition,

  /// Unique name of the rule.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> ruleName,

  /// State of the rule. Valid values are `ENABLED` and `DISABLED`.
  final pulumi.Input<String?>? ruleState,
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'ruleDefinition': ruleDefinition,
      'ruleName': ruleName,
      'ruleState': ?ruleState,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      ruleDefinition: pulumi.decodeInput(
        map['ruleDefinition'],
        pulumi.decodeString,
      ),
      ruleName: pulumi.decodeInput(map['ruleName'], pulumi.decodeString),
      ruleState: pulumi.decodeOptionalInput(
        map['ruleState'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
