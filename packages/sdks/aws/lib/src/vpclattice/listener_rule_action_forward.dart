// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listener_rule_action_forward_target_group.dart';

class const ListenerRuleActionForward({
  /// Target groups that traffic matching the rule is forwarded to. See `targetGroups` Block for details.
  required final pulumi.Input<List<ListenerRuleActionForwardTargetGroup>>
  targetGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
