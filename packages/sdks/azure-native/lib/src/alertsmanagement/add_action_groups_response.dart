// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Add action groups to alert processing rule.
class const AddActionGroupsResponse({
  /// List of action group Ids to add to alert processing rule.
  required final pulumi.Input<List<String>> actionGroupIds,

  /// Action that should be applied.
  /// Expected value is 'AddActionGroups'.
  required final pulumi.Input<String> actionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionGroupIds': actionGroupIds,
      'actionType': actionType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionGroupIds: pulumi.decodeInput(
        map['actionGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      actionType: pulumi.decodeInput(map['actionType'], pulumi.decodeString),
    );
  }
}
