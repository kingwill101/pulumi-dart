// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_durabletask_task_hub_args_doc}
/// The set of arguments for TaskHub.
/// {@endtemplate}
/// {@macro pulumi_durabletask_task_hub_args_doc}
class const TaskHubArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Scheduler
  required final pulumi.Input<String> schedulerName,

  /// The name of the TaskHub
  final pulumi.Input<String?>? taskHubName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'schedulerName': schedulerName,
      'taskHubName': ?taskHubName,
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
      taskHubName: pulumi.decodeOptionalInput(
        map['taskHubName'],
        pulumi.decodeString,
      ),
    );
  }
}
