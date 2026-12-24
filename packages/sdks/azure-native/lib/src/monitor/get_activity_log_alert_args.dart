// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_monitor_get_activity_log_alert_args_doc}
/// Arguments for getActivityLogAlert.
/// {@endtemplate}
/// {@macro pulumi_monitor_get_activity_log_alert_args_doc}
class const GetActivityLogAlertArgs({
  /// The name of the Activity Log Alert rule.
  required final pulumi.Input<String> activityLogAlertName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activityLogAlertName': activityLogAlertName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activityLogAlertName: pulumi.decodeInput(
        map['activityLogAlertName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
