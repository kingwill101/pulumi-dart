// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workflow_concurrency.dart';
import 'workflow_default_retention.dart';
import 'workflow_limits.dart';
import 'workflow_schedule.dart';

/// {@template pulumi_index_workflow_workflow_args_doc}
/// The set of arguments for Workflow.
/// {@endtemplate}
/// {@macro pulumi_index_workflow_workflow_args_doc}
class const WorkflowArgs({
  required final pulumi.Input<String> accountId,
  required final pulumi.Input<String> className,
  final pulumi.Input<WorkflowConcurrency?>? concurrency,

  /// Default retention applied to instances of this version when they do not set their own retention.
  final pulumi.Input<WorkflowDefaultRetention?>? defaultRetention,

  /// Jurisdiction where instances of this workflow run and store data. Can only be set when the workflow is created and cannot be changed afterwards; omit it to keep the existing jurisdiction.
  /// Available values: "eu", "fedramp", "us".
  final pulumi.Input<String?>? jurisdiction,
  final pulumi.Input<WorkflowLimits?>? limits,
  final pulumi.Input<List<WorkflowSchedule>?>? schedules,
  required final pulumi.Input<String> scriptName,
  required final pulumi.Input<String> workflowName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'className': className,
      'concurrency':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowConcurrency,
            Map<String, dynamic>
          >(concurrency, (value) => value.toMap()),
      'defaultRetention':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowDefaultRetention,
            Map<String, dynamic>
          >(defaultRetention, (value) => value.toMap()),
      'jurisdiction': ?jurisdiction,
      'limits':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowLimits,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'schedules':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkflowSchedule>,
            List<Map<String, dynamic>>
          >(
            schedules,
            (value) =>
                pulumi.Input.encodeList<WorkflowSchedule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'scriptName': scriptName,
      'workflowName': workflowName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      className: pulumi.decodeInput(map['className'], pulumi.decodeString),
      concurrency: pulumi.decodeOptionalObjectInput(
        map['concurrency'],
        WorkflowConcurrency.fromMap,
      ),
      defaultRetention: pulumi.decodeOptionalObjectInput(
        map['defaultRetention'],
        WorkflowDefaultRetention.fromMap,
      ),
      jurisdiction: pulumi.decodeOptionalInput(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      limits: pulumi.decodeOptionalObjectInput(
        map['limits'],
        WorkflowLimits.fromMap,
      ),
      schedules: pulumi.decodeOptionalInput(
        map['schedules'],
        (value) => pulumi.decodeObjectList(value, WorkflowSchedule.fromMap),
      ),
      scriptName: pulumi.decodeInput(map['scriptName'], pulumi.decodeString),
      workflowName: pulumi.decodeInput(
        map['workflowName'],
        pulumi.decodeString,
      ),
    );
  }
}
