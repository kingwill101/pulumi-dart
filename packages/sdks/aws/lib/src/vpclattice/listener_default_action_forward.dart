// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listener_default_action_forward_target_group.dart';

class const ListenerDefaultActionForward({
  /// One or more target group blocks. See `targetGroups` Block below.
  final pulumi.Input<List<ListenerDefaultActionForwardTargetGroup>?>?
  targetGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetGroups':
          ?pulumi.Input.mapOptionalInputValue<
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
      targetGroups: pulumi.decodeOptionalInput(
        map['targetGroups'],
        (value) => pulumi.decodeObjectList(
          value,
          ListenerDefaultActionForwardTargetGroup.fromMap,
        ),
      ),
    );
  }
}
