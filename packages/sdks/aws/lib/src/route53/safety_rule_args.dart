// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'safety_rule_rule_config.dart';

/// {@template pulumi_route53_recovery_control_safety_rule_safety_rule_args_doc}
/// The set of arguments for SafetyRule.
/// {@endtemplate}
/// {@macro pulumi_route53_recovery_control_safety_rule_safety_rule_args_doc}
class const SafetyRuleArgs({
  /// Routing controls that are part of transactions that are evaluated to determine if a request to change a routing control state is allowed.
  final pulumi.Input<List<String>?>? assertedControls,

  /// ARN of the control panel in which this safety rule will reside.
  required final pulumi.Input<String> controlPanelArn,

  /// Gating controls for the new gating rule. That is, routing controls that are evaluated by the rule configuration that you specify.
  final pulumi.Input<List<String>?>? gatingControls,

  /// Name describing the safety rule.
  final pulumi.Input<String?>? name,

  /// Configuration block for safety rule criteria. See below.
  required final pulumi.Input<SafetyRuleRuleConfig> ruleConfig,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Routing controls that can only be set or unset if the specified `ruleConfig` evaluates to true for the specified `gatingControls`.
  final pulumi.Input<List<String>?>? targetControls,

  /// Evaluation period, in milliseconds (ms), during which any request against the target routing controls will fail.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<int> waitPeriodMs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assertedControls': ?assertedControls,
      'controlPanelArn': controlPanelArn,
      'gatingControls': ?gatingControls,
      'name': ?name,
      'ruleConfig':
          pulumi.Input.mapInputValue<
            SafetyRuleRuleConfig,
            Map<String, dynamic>
          >(ruleConfig, (value) => value.toMap()),
      'tags': ?tags,
      'targetControls': ?targetControls,
      'waitPeriodMs': waitPeriodMs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assertedControls: pulumi.decodeOptionalInput(
        map['assertedControls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      controlPanelArn: pulumi.decodeInput(
        map['controlPanelArn'],
        pulumi.decodeString,
      ),
      gatingControls: pulumi.decodeOptionalInput(
        map['gatingControls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ruleConfig: pulumi.decodeObjectInput(
        map['ruleConfig'],
        SafetyRuleRuleConfig.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetControls: pulumi.decodeOptionalInput(
        map['targetControls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      waitPeriodMs: pulumi.decodeInput(map['waitPeriodMs'], pulumi.decodeInt),
    );
  }
}
