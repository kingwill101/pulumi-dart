// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitor_get_action_group_args_doc}
/// Arguments for getActionGroup.
/// {@endtemplate}
/// {@macro pulumi_monitor_get_action_group_args_doc}
class const GetActionGroupArgs({
  /// The name of the action group.
  required final pulumi.Input<String> actionGroupName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionGroupName': actionGroupName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionGroupName: pulumi.decodeInput(
        map['actionGroupName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
