// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_listener_rule_action_forward_stickiness.dart';
import 'get_listener_rule_action_forward_target_group.dart';

class const GetListenerRuleActionForward({
  /// Target group stickiness for the rule.
  /// Detailed below.
  final pulumi.Input<List<GetListenerRuleActionForwardStickiness>?>?
  stickinesses,

  /// Set of target groups for the action.
  /// Detailed below.
  final pulumi.Input<List<GetListenerRuleActionForwardTargetGroup>?>?
  targetGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'stickinesses':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetListenerRuleActionForwardStickiness>,
            List<Map<String, dynamic>>
          >(
            stickinesses,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerRuleActionForwardStickiness,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetListenerRuleActionForwardTargetGroup>,
            List<Map<String, dynamic>>
          >(
            targetGroups,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerRuleActionForwardTargetGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      stickinesses: pulumi.decodeOptionalInput(
        map['stickinesses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetListenerRuleActionForwardStickiness.fromMap,
        ),
      ),
      targetGroups: pulumi.decodeOptionalInput(
        map['targetGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetListenerRuleActionForwardTargetGroup.fromMap,
        ),
      ),
    );
  }
}
