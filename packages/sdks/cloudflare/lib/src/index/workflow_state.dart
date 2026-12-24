// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workflow_concurrency.dart';
import 'workflow_default_retention.dart';
import 'workflow_limits.dart';
import 'workflow_schedule.dart';

/// Input properties used for looking up and filtering Workflow resources.
class const WorkflowState({
  final pulumi.Input<String?>? accountId,
  final pulumi.Input<String?>? className,
  final pulumi.Input<WorkflowConcurrency?>? concurrency,
  final pulumi.Input<String?>? createdOn,

  /// Default retention applied to instances of this version when they do not set their own retention.
  final pulumi.Input<WorkflowDefaultRetention?>? defaultRetention,
  final pulumi.Input<Map<String, double>?>? instances,
  final pulumi.Input<double?>? isDeleted,

  /// Jurisdiction where instances of this workflow run and store data. Can only be set when the workflow is created and cannot be changed afterwards; omit it to keep the existing jurisdiction.
  /// Available values: "eu", "fedramp", "us".
  final pulumi.Input<String?>? jurisdiction,
  final pulumi.Input<WorkflowLimits?>? limits,
  final pulumi.Input<String?>? modifiedOn,
  final pulumi.Input<String?>? name,
  final pulumi.Input<List<WorkflowSchedule>?>? schedules,

  /// Whether the bound Worker was deleted, leaving this Workflow inactive.
  final pulumi.Input<bool?>? scriptDeleted,
  final pulumi.Input<String?>? scriptName,
  final pulumi.Input<double?>? terminatorRunning,
  final pulumi.Input<String?>? triggeredOn,
  final pulumi.Input<String?>? versionId,
  final pulumi.Input<String?>? workflowName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'className': ?className,
      'concurrency':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowConcurrency,
            Map<String, dynamic>
          >(concurrency, (value) => value.toMap()),
      'createdOn': ?createdOn,
      'defaultRetention':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowDefaultRetention,
            Map<String, dynamic>
          >(defaultRetention, (value) => value.toMap()),
      'instances': ?instances,
      'isDeleted': ?isDeleted,
      'jurisdiction': ?jurisdiction,
      'limits':
          ?pulumi.Input.mapOptionalInputValue<
            WorkflowLimits,
            Map<String, dynamic>
          >(limits, (value) => value.toMap()),
      'modifiedOn': ?modifiedOn,
      'name': ?name,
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
      'scriptDeleted': ?scriptDeleted,
      'scriptName': ?scriptName,
      'terminatorRunning': ?terminatorRunning,
      'triggeredOn': ?triggeredOn,
      'versionId': ?versionId,
      'workflowName': ?workflowName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      className: pulumi.decodeOptionalInput(
        map['className'],
        pulumi.decodeString,
      ),
      concurrency: pulumi.decodeOptionalObjectInput(
        map['concurrency'],
        WorkflowConcurrency.fromMap,
      ),
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      defaultRetention: pulumi.decodeOptionalObjectInput(
        map['defaultRetention'],
        WorkflowDefaultRetention.fromMap,
      ),
      instances: pulumi.decodeOptionalInput(
        map['instances'],
        (value) => pulumi.decodeMap(value, pulumi.decodeNumber),
      ),
      isDeleted: pulumi.decodeOptionalInput(
        map['isDeleted'],
        pulumi.decodeNumber,
      ),
      jurisdiction: pulumi.decodeOptionalInput(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      limits: pulumi.decodeOptionalObjectInput(
        map['limits'],
        WorkflowLimits.fromMap,
      ),
      modifiedOn: pulumi.decodeOptionalInput(
        map['modifiedOn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      schedules: pulumi.decodeOptionalInput(
        map['schedules'],
        (value) => pulumi.decodeObjectList(value, WorkflowSchedule.fromMap),
      ),
      scriptDeleted: pulumi.decodeOptionalInput(
        map['scriptDeleted'],
        pulumi.decodeBool,
      ),
      scriptName: pulumi.decodeOptionalInput(
        map['scriptName'],
        pulumi.decodeString,
      ),
      terminatorRunning: pulumi.decodeOptionalInput(
        map['terminatorRunning'],
        pulumi.decodeNumber,
      ),
      triggeredOn: pulumi.decodeOptionalInput(
        map['triggeredOn'],
        pulumi.decodeString,
      ),
      versionId: pulumi.decodeOptionalInput(
        map['versionId'],
        pulumi.decodeString,
      ),
      workflowName: pulumi.decodeOptionalInput(
        map['workflowName'],
        pulumi.decodeString,
      ),
    );
  }
}
