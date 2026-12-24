// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_listener_rule_action.dart';
import 'get_listener_rule_condition.dart';
import 'get_listener_rule_transform.dart';

/// {@template pulumi_lb_get_listener_rule_get_listener_rule_args_doc}
/// Arguments for getListenerRule.
/// {@endtemplate}
/// {@macro pulumi_lb_get_listener_rule_get_listener_rule_args_doc}
class const GetListenerRuleArgs({
  /// List of actions associated with the rule, sorted by `order`.
  /// Detailed below.
  final pulumi.Input<List<GetListenerRuleAction>?>? actions,

  /// ARN of the Listener Rule.
  /// Either `arn` or `listenerArn` must be set.
  final pulumi.Input<String?>? arn,

  /// Set of conditions associated with the rule.
  /// Detailed below.
  final pulumi.Input<List<GetListenerRuleCondition>?>? conditions,

  /// ARN of the associated Listener.
  /// Either `arn` or `listenerArn` must be set.
  final pulumi.Input<String?>? listenerArn,

  /// Priority of the Listener Rule within the Listener.
  /// Must be set if `listenerArn` is set, otherwise must not be set.
  final pulumi.Input<int?>? priority,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Block for transform to apply to requests that match this rule. Detailed below.
  final pulumi.Input<List<GetListenerRuleTransform>?>? transforms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetListenerRuleAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerRuleAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'arn': ?arn,
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetListenerRuleCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerRuleCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'listenerArn': ?listenerArn,
      'priority': ?priority,
      'region': ?region,
      'transforms':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetListenerRuleTransform>,
            List<Map<String, dynamic>>
          >(
            transforms,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerRuleTransform,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) =>
            pulumi.decodeObjectList(value, GetListenerRuleAction.fromMap),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) =>
            pulumi.decodeObjectList(value, GetListenerRuleCondition.fromMap),
      ),
      listenerArn: pulumi.decodeOptionalInput(
        map['listenerArn'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      transforms: pulumi.decodeOptionalInput(
        map['transforms'],
        (value) =>
            pulumi.decodeObjectList(value, GetListenerRuleTransform.fromMap),
      ),
    );
  }
}
