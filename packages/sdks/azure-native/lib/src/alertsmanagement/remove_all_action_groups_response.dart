// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates if all action groups should be removed.
class const RemoveAllActionGroupsResponse({
  /// Action that should be applied.
  /// Expected value is 'RemoveAllActionGroups'.
  required final pulumi.Input<String> actionType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'actionType': actionType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionType: pulumi.decodeInput(map['actionType'], pulumi.decodeString),
    );
  }
}
