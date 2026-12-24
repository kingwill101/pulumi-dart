// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'safety_rule_rule_config.dart';

/// Input properties used for looking up and filtering SafetyRule resources.
class const SafetyRuleState({
  /// ARN of the safety rule.
  final pulumi.Input<String?>? arn,

  /// Routing controls that are part of transactions that are evaluated to determine if a request to change a routing control state is allowed.
  final pulumi.Input<List<String>?>? assertedControls,

  /// ARN of the control panel in which this safety rule will reside.
  final pulumi.Input<String?>? controlPanelArn,

  /// Gating controls for the new gating rule. That is, routing controls that are evaluated by the rule configuration that you specify.
  final pulumi.Input<List<String>?>? gatingControls,

  /// Name describing the safety rule.
  final pulumi.Input<String?>? name,

  /// Configuration block for safety rule criteria. See below.
  final pulumi.Input<SafetyRuleRuleConfig?>? ruleConfig,

  /// Status of the safety rule. `PENDING` when it is being created/updated, `PENDING_DELETION` when it is being deleted, and `DEPLOYED` otherwise.
  final pulumi.Input<String?>? status,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Routing controls that can only be set or unset if the specified `ruleConfig` evaluates to true for the specified `gatingControls`.
  final pulumi.Input<List<String>?>? targetControls,

  /// Evaluation period, in milliseconds (ms), during which any request against the target routing controls will fail.
  ///
  /// The following arguments are optional:
  final pulumi.Input<int?>? waitPeriodMs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'assertedControls': ?assertedControls,
      'controlPanelArn': ?controlPanelArn,
      'gatingControls': ?gatingControls,
      'name': ?name,
      'ruleConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SafetyRuleRuleConfig,
            Map<String, dynamic>
          >(ruleConfig, (value) => value.toMap()),
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'targetControls': ?targetControls,
      'waitPeriodMs': ?waitPeriodMs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      assertedControls: pulumi.decodeOptionalInput(
        map['assertedControls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      controlPanelArn: pulumi.decodeOptionalInput(
        map['controlPanelArn'],
        pulumi.decodeString,
      ),
      gatingControls: pulumi.decodeOptionalInput(
        map['gatingControls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ruleConfig: pulumi.decodeOptionalObjectInput(
        map['ruleConfig'],
        SafetyRuleRuleConfig.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetControls: pulumi.decodeOptionalInput(
        map['targetControls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      waitPeriodMs: pulumi.decodeOptionalInput(
        map['waitPeriodMs'],
        pulumi.decodeInt,
      ),
    );
  }
}
