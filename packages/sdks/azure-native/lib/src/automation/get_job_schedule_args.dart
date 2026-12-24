// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automation_get_job_schedule_args_doc}
/// Arguments for getJobSchedule.
/// {@endtemplate}
/// {@macro pulumi_automation_get_job_schedule_args_doc}
class const GetJobScheduleArgs({
  /// The name of the automation account.
  required final pulumi.Input<String> automationAccountName,

  /// The job schedule name.
  required final pulumi.Input<String> jobScheduleId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'jobScheduleId': jobScheduleId,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      jobScheduleId: pulumi.decodeInput(
        map['jobScheduleId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
