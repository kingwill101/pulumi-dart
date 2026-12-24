// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_computeschedule_get_scheduled_action_args_doc}
/// Arguments for getScheduledAction.
/// {@endtemplate}
/// {@macro pulumi_computeschedule_get_scheduled_action_args_doc}
class const GetScheduledActionArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the ScheduledAction
  required final pulumi.Input<String> scheduledActionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'scheduledActionName': scheduledActionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scheduledActionName: pulumi.decodeInput(
        map['scheduledActionName'],
        pulumi.decodeString,
      ),
    );
  }
}
