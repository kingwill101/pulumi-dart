// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_listener_rule_action.dart';
import 'get_listener_rule_condition.dart';
import 'get_listener_rule_transform.dart';

/// Result data returned by getListenerRule.
class const GetListenerRuleResult({
  /// List of actions associated with the rule, sorted by `order`.
  /// Detailed below.
  final List<GetListenerRuleAction>? actions,

  /// ARN of the target group.
  final String? arn,

  /// Set of conditions associated with the rule.
  /// Detailed below.
  final List<GetListenerRuleCondition>? conditions,
  final String? listenerArn,
  final int? priority,
  final String? region,

  /// Tags assigned to the Listener Rule.
  final Map<String, String>? tags,

  /// Block for transform to apply to requests that match this rule. Detailed below.
  final List<GetListenerRuleTransform>? transforms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': ?switch (actions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetListenerRuleAction, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'arn': ?arn,
      'conditions': ?switch (conditions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetListenerRuleCondition,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'listenerArn': ?listenerArn,
      'priority': ?priority,
      'region': ?region,
      'tags': ?tags,
      'transforms': ?switch (transforms) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetListenerRuleTransform,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptional(
        map['actions'],
        (value) =>
            pulumi.decodeObjectList(value, GetListenerRuleAction.fromMap),
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      conditions: pulumi.decodeOptional(
        map['conditions'],
        (value) =>
            pulumi.decodeObjectList(value, GetListenerRuleCondition.fromMap),
      ),
      listenerArn: pulumi.decodeOptional(
        map['listenerArn'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeInt),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      transforms: pulumi.decodeOptional(
        map['transforms'],
        (value) =>
            pulumi.decodeObjectList(value, GetListenerRuleTransform.fromMap),
      ),
    );
  }
}
