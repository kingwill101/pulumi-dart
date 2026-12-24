// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listener_rule_action_forward_stickiness.dart';
import 'listener_rule_action_forward_target_group.dart';

class const ListenerRuleActionForward({
  /// The target group stickiness for the rule.
  final pulumi.Input<ListenerRuleActionForwardStickiness?>? stickiness,

  /// One or more target group blocks.
  required final pulumi.Input<List<ListenerRuleActionForwardTargetGroup>>
  targetGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'stickiness':
          ?pulumi.Input.mapOptionalInputValue<
            ListenerRuleActionForwardStickiness,
            Map<String, dynamic>
          >(stickiness, (value) => value.toMap()),
      'targetGroups':
          pulumi.Input.mapInputValue<
            List<ListenerRuleActionForwardTargetGroup>,
            List<Map<String, dynamic>>
          >(
            targetGroups,
            (value) =>
                pulumi.Input.encodeList<
                  ListenerRuleActionForwardTargetGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      stickiness: pulumi.decodeOptionalObjectInput(
        map['stickiness'],
        ListenerRuleActionForwardStickiness.fromMap,
      ),
      targetGroups: pulumi.decodeInput(
        map['targetGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          ListenerRuleActionForwardTargetGroup.fromMap,
        ),
      ),
    );
  }
}
