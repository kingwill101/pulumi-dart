// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_group.dart';

/// A list of Activity Log Alert rule actions.
class const ActionList({
  /// The list of the Action Groups.
  final pulumi.Input<List<ActionGroup>?>? actionGroups,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActionGroup>,
            List<Map<String, dynamic>>
          >(
            actionGroups,
            (value) =>
                pulumi.Input.encodeList<ActionGroup, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionGroups: pulumi.decodeOptionalInput(
        map['actionGroups'],
        (value) => pulumi.decodeObjectList(value, ActionGroup.fromMap),
      ),
    );
  }
}
