// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'automation_rule_v2_action.dart';
import 'automation_rule_v2_criteria.dart';

/// Input properties used for looking up and filtering AutomationRuleV2 resources.
class const AutomationRuleV2State({
  /// Actions to take when the rule matches. Maximum of 1 action block. See `action` below.
  final pulumi.Input<AutomationRuleV2Action?>? action,
  final pulumi.Input<String?>? arn,

  /// Filtering type and configuration of the automation rule. See `criteria` below.
  final pulumi.Input<AutomationRuleV2Criteria?>? criteria,

  /// A description of the automation rule.
  final pulumi.Input<String?>? description,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the automation rule.
  final pulumi.Input<String?>? ruleId,

  /// The name of the automation rule.
  final pulumi.Input<String?>? ruleName,

  /// The priority of the rule. Lower values indicate higher priority.
  final pulumi.Input<double?>? ruleOrder,

  /// The status of the rule. Valid values: `ENABLED`, `DISABLED`. Defaults to `ENABLED`.
  final pulumi.Input<String?>? ruleStatus,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<
            AutomationRuleV2Action,
            Map<String, dynamic>
          >(action, (value) => value.toMap()),
      'arn': ?arn,
      'criteria':
          ?pulumi.Input.mapOptionalInputValue<
            AutomationRuleV2Criteria,
            Map<String, dynamic>
          >(criteria, (value) => value.toMap()),
      'description': ?description,
      'region': ?region,
      'ruleId': ?ruleId,
      'ruleName': ?ruleName,
      'ruleOrder': ?ruleOrder,
      'ruleStatus': ?ruleStatus,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeOptionalObjectInput(
        map['action'],
        AutomationRuleV2Action.fromMap,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      criteria: pulumi.decodeOptionalObjectInput(
        map['criteria'],
        AutomationRuleV2Criteria.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      ruleId: pulumi.decodeOptionalInput(map['ruleId'], pulumi.decodeString),
      ruleName: pulumi.decodeOptionalInput(
        map['ruleName'],
        pulumi.decodeString,
      ),
      ruleOrder: pulumi.decodeOptionalInput(
        map['ruleOrder'],
        pulumi.decodeNumber,
      ),
      ruleStatus: pulumi.decodeOptionalInput(
        map['ruleStatus'],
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
    );
  }
}
