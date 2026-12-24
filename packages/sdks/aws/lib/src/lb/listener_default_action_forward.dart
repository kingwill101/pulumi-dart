// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listener_default_action_forward_stickiness.dart';
import 'listener_default_action_forward_target_group.dart';

class const ListenerDefaultActionForward({
  /// Configuration block for target group stickiness for the rule. See below.
  final pulumi.Input<ListenerDefaultActionForwardStickiness?>? stickiness,

  /// Set of 1-5 target group blocks. See below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<List<ListenerDefaultActionForwardTargetGroup>>
  targetGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'stickiness':
          ?pulumi.Input.mapOptionalInputValue<
            ListenerDefaultActionForwardStickiness,
            Map<String, dynamic>
          >(stickiness, (value) => value.toMap()),
      'targetGroups':
          pulumi.Input.mapInputValue<
            List<ListenerDefaultActionForwardTargetGroup>,
            List<Map<String, dynamic>>
          >(
            targetGroups,
            (value) =>
                pulumi.Input.encodeList<
                  ListenerDefaultActionForwardTargetGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      stickiness: pulumi.decodeOptionalObjectInput(
        map['stickiness'],
        ListenerDefaultActionForwardStickiness.fromMap,
      ),
      targetGroups: pulumi.decodeInput(
        map['targetGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          ListenerDefaultActionForwardTargetGroup.fromMap,
        ),
      ),
    );
  }
}
