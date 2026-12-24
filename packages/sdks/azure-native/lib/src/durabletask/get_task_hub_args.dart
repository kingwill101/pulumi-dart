// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_durabletask_get_task_hub_args_doc}
/// Arguments for getTaskHub.
/// {@endtemplate}
/// {@macro pulumi_durabletask_get_task_hub_args_doc}
class const GetTaskHubArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Scheduler
  required final pulumi.Input<String> schedulerName,

  /// The name of the TaskHub
  required final pulumi.Input<String> taskHubName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'schedulerName': schedulerName,
      'taskHubName': taskHubName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      schedulerName: pulumi.decodeInput(
        map['schedulerName'],
        pulumi.decodeString,
      ),
      taskHubName: pulumi.decodeInput(map['taskHubName'], pulumi.decodeString),
    );
  }
}
