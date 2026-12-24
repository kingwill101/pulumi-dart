// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'runbook_association_property.dart';
import 'schedule_association_property.dart';

/// {@template pulumi_automation_job_schedule_args_doc}
/// The set of arguments for JobSchedule.
/// {@endtemplate}
/// {@macro pulumi_automation_job_schedule_args_doc}
class const JobScheduleArgs({
  /// The name of the automation account.
  required final pulumi.Input<String> automationAccountName,

  /// The job schedule name.
  final pulumi.Input<String?>? jobScheduleId,

  /// Gets or sets a list of job properties.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Gets or sets the hybrid worker group that the scheduled job should run on.
  final pulumi.Input<String?>? runOn,

  /// Gets or sets the runbook.
  required final pulumi.Input<RunbookAssociationProperty> runbook,

  /// Gets or sets the schedule.
  required final pulumi.Input<ScheduleAssociationProperty> schedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automationAccountName': automationAccountName,
      'jobScheduleId': ?jobScheduleId,
      'parameters': ?parameters,
      'resourceGroupName': resourceGroupName,
      'runOn': ?runOn,
      'runbook':
          pulumi.Input.mapInputValue<
            RunbookAssociationProperty,
            Map<String, dynamic>
          >(runbook, (value) => value.toMap()),
      'schedule':
          pulumi.Input.mapInputValue<
            ScheduleAssociationProperty,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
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
      runbook: pulumi.decodeObjectInput(
        map['runbook'],
        RunbookAssociationProperty.fromMap,
      ),
      schedule: pulumi.decodeObjectInput(
        map['schedule'],
        ScheduleAssociationProperty.fromMap,
      ),
    );
  }
}
