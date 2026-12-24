// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'centralization_rule_for_organization_rule.dart';
import 'centralization_rule_for_organization_timeouts.dart';

/// {@template pulumi_observabilityadmin_centralization_rule_for_organization_centralization_rule_for_organization_args_doc}
/// The set of arguments for CentralizationRuleForOrganization.
/// {@endtemplate}
/// {@macro pulumi_observabilityadmin_centralization_rule_for_organization_centralization_rule_for_organization_args_doc}
class const CentralizationRuleForOrganizationArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block for the centralization rule. See `rule` Block below.
  required final pulumi.Input<CentralizationRuleForOrganizationRule> rule,

  /// Name of the centralization rule. Must be unique within the organization.
  required final pulumi.Input<String> ruleName,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<CentralizationRuleForOrganizationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'rule':
          pulumi.Input.mapInputValue<
            CentralizationRuleForOrganizationRule,
            Map<String, dynamic>
          >(rule, (value) => value.toMap()),
      'ruleName': ruleName,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            CentralizationRuleForOrganizationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      rule: pulumi.decodeObjectInput(
        map['rule'],
        CentralizationRuleForOrganizationRule.fromMap,
      ),
      ruleName: pulumi.decodeInput(map['ruleName'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        CentralizationRuleForOrganizationTimeouts.fromMap,
      ),
    );
  }
}
