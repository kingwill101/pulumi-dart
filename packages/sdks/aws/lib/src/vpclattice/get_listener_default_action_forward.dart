// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_listener_default_action_forward_target_group.dart';

class const GetListenerDefaultActionForward({
  /// Target groups that the listener forwards traffic to. See `targetGroups` Block below.
  required final pulumi.Input<List<GetListenerDefaultActionForwardTargetGroup>>
  targetGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
