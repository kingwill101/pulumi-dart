// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_cloudwatch_contributor_managed_insight_rule_contributor_managed_insight_rule_args_doc}
/// The set of arguments for ContributorManagedInsightRule.
/// {@endtemplate}
/// {@macro pulumi_cloudwatch_contributor_managed_insight_rule_contributor_managed_insight_rule_args_doc}
class const ContributorManagedInsightRuleArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of an Amazon Web Services resource that has managed Contributor Insights rules.
  required final pulumi.Input<String> resourceArn,
  final pulumi.Input<String?>? state,
  final pulumi.Input<Map<String, String>?>? tags,

  /// Template name for the managed Contributor Insights rule, as returned by ListManagedInsightRules.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> templateName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'resourceArn': resourceArn,
      'state': ?state,
      'tags': ?tags,
      'templateName': templateName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceArn: pulumi.decodeInput(map['resourceArn'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      templateName: pulumi.decodeInput(
        map['templateName'],
        pulumi.decodeString,
      ),
    );
  }
}
