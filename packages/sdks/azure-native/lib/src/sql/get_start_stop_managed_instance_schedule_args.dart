// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_start_stop_managed_instance_schedule_args_doc}
/// Arguments for getStartStopManagedInstanceSchedule.
/// {@endtemplate}
/// {@macro pulumi_sql_get_start_stop_managed_instance_schedule_args_doc}
class const GetStartStopManagedInstanceScheduleArgs({
  /// The name of the managed instance.
  required final pulumi.Input<String> managedInstanceName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the managed instance Start/Stop schedule.
  required final pulumi.Input<String> startStopScheduleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'managedInstanceName': managedInstanceName,
      'resourceGroupName': resourceGroupName,
      'startStopScheduleName': startStopScheduleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      managedInstanceName: pulumi.decodeInput(
        map['managedInstanceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      startStopScheduleName: pulumi.decodeInput(
        map['startStopScheduleName'],
        pulumi.decodeString,
      ),
    );
  }
}
