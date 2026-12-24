// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'rule_group_activated_rule.dart';

/// {@template pulumi_wafregional_rule_group_rule_group_args_doc}
/// The set of arguments for RuleGroup.
/// {@endtemplate}
/// {@macro pulumi_wafregional_rule_group_rule_group_args_doc}
class const RuleGroupArgs({
  /// List of activated rules. See `activatedRule` Block below for details.
  final pulumi.Input<List<RuleGroupActivatedRule>?>? activatedRules,

  /// Friendly name for the metrics from the rule group.
  required final pulumi.Input<String> metricName,

  /// Friendly name of the rule group.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Key-value map of resource tags. .If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activatedRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<RuleGroupActivatedRule>,
            List<Map<String, dynamic>>
          >(
            activatedRules,
            (value) =>
                pulumi.Input.encodeList<
                  RuleGroupActivatedRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metricName': metricName,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activatedRules: pulumi.decodeOptionalInput(
        map['activatedRules'],
        (value) =>
            pulumi.decodeObjectList(value, RuleGroupActivatedRule.fromMap),
      ),
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
