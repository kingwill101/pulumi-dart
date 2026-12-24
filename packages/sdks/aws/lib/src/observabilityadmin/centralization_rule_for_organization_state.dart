// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'centralization_rule_for_organization_rule.dart';
import 'centralization_rule_for_organization_timeouts.dart';

/// Input properties used for looking up and filtering CentralizationRuleForOrganization resources.
class const CentralizationRuleForOrganizationState({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block for the centralization rule. See `rule` Block below.
  final pulumi.Input<CentralizationRuleForOrganizationRule?>? rule,

  /// ARN of the centralization rule.
  final pulumi.Input<String?>? ruleArn,

  /// Name of the centralization rule. Must be unique within the organization.
  final pulumi.Input<String?>? ruleName,

  /// Reason tag propagation is unhealthy, when applicable (for example, `RoleNotAssumable` or `RoleLacksPermissions`).
  final pulumi.Input<String?>? tagPropagationFailureReason,

  /// Health status of tag propagation for the rule (for example, `Healthy` or `Unhealthy`). Independent of the overall rule health.
  final pulumi.Input<String?>? tagPropagationStatus,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<CentralizationRuleForOrganizationTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'rule':
          ?pulumi.Input.mapOptionalInputValue<
            CentralizationRuleForOrganizationRule,
            Map<String, dynamic>
          >(rule, (value) => value.toMap()),
      'ruleArn': ?ruleArn,
      'ruleName': ?ruleName,
      'tagPropagationFailureReason': ?tagPropagationFailureReason,
      'tagPropagationStatus': ?tagPropagationStatus,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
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
      rule: pulumi.decodeOptionalObjectInput(
        map['rule'],
        CentralizationRuleForOrganizationRule.fromMap,
      ),
      ruleArn: pulumi.decodeOptionalInput(map['ruleArn'], pulumi.decodeString),
      ruleName: pulumi.decodeOptionalInput(
        map['ruleName'],
        pulumi.decodeString,
      ),
      tagPropagationFailureReason: pulumi.decodeOptionalInput(
        map['tagPropagationFailureReason'],
        pulumi.decodeString,
      ),
      tagPropagationStatus: pulumi.decodeOptionalInput(
        map['tagPropagationStatus'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        CentralizationRuleForOrganizationTimeouts.fromMap,
      ),
    );
  }
}
