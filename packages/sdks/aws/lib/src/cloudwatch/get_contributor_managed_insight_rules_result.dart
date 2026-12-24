// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_contributor_managed_insight_rules_managed_rule.dart';

/// Result data returned by getContributorManagedInsightRules.
class const GetContributorManagedInsightRulesResult({
  /// Managed rules that are available for the specified Amazon Web Services resource. See `managedRules reference` below for details.
  final List<GetContributorManagedInsightRulesManagedRule>? managedRules,
  final String? region,

  /// If a managed rule is enabled, this is the ARN for the related Amazon Web Services resource.
  final String? resourceArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedRules': ?switch (managedRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetContributorManagedInsightRulesManagedRule,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'region': ?region,
      'resourceArn': ?resourceArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedRules: pulumi.decodeOptional(
        map['managedRules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetContributorManagedInsightRulesManagedRule.fromMap,
        ),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      resourceArn: pulumi.decodeOptional(
        map['resourceArn'],
        pulumi.decodeString,
      ),
    );
  }
}
