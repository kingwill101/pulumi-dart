// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_automation_job_schedule_job_schedule_args_doc}
/// The set of arguments for JobSchedule.
/// {@endtemplate}
/// {@macro pulumi_automation_job_schedule_job_schedule_args_doc}
class const JobScheduleArgs({
  /// The name of the Automation Account in which the Job Schedule is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> automationAccountName,

  /// The UUID identifying the Automation Job Schedule. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? jobScheduleId,

  /// A map of key/value pairs corresponding to the arguments that can be passed to the Runbook. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** The parameter keys/names must strictly be in lowercase, even if this is not the case in the runbook. This is due to a limitation in Azure Automation where the parameter names are normalized. The values specified don't have this limitation.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// The name of the resource group in which the Job Schedule is created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of a Hybrid Worker Group the Runbook will be executed on. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? runOn,

  /// The name of a Runbook to link to a Schedule. It needs to be in the same Automation Account as the Schedule and Job Schedule. Changing this forces a new resource to be created.
  required final pulumi.Input<String> runbookName,

  /// The name of the Schedule. Changing this forces a new resource to be created.
  required final pulumi.Input<String> scheduleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'jobScheduleId': ?jobScheduleId,
      'parameters': ?parameters,
      'resourceGroupName': resourceGroupName,
      'runOn': ?runOn,
      'runbookName': runbookName,
      'scheduleName': scheduleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automationAccountName: pulumi.decodeInput(
        map['automationAccountName'],
        pulumi.decodeString,
      ),
      jobScheduleId: pulumi.decodeOptionalInput(
        map['jobScheduleId'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      runOn: pulumi.decodeOptionalInput(map['runOn'], pulumi.decodeString),
      runbookName: pulumi.decodeInput(map['runbookName'], pulumi.decodeString),
      scheduleName: pulumi.decodeInput(
        map['scheduleName'],
        pulumi.decodeString,
      ),
    );
  }
}
