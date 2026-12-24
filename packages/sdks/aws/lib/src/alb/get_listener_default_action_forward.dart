// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_listener_default_action_forward_stickiness.dart';
import 'get_listener_default_action_forward_target_group.dart';

class const GetListenerDefaultActionForward({
  required final pulumi.Input<List<GetListenerDefaultActionForwardStickiness>>
  stickinesses,
  required final pulumi.Input<List<GetListenerDefaultActionForwardTargetGroup>>
  targetGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'stickinesses':
          pulumi.Input.mapInputValue<
            List<GetListenerDefaultActionForwardStickiness>,
            List<Map<String, dynamic>>
          >(
            stickinesses,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerDefaultActionForwardStickiness,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetGroups':
          pulumi.Input.mapInputValue<
            List<GetListenerDefaultActionForwardTargetGroup>,
            List<Map<String, dynamic>>
          >(
            targetGroups,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerDefaultActionForwardTargetGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      stickinesses: pulumi.decodeInput(
        map['stickinesses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetListenerDefaultActionForwardStickiness.fromMap,
        ),
      ),
      targetGroups: pulumi.decodeInput(
        map['targetGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          GetListenerDefaultActionForwardTargetGroup.fromMap,
        ),
      ),
    );
  }
}
