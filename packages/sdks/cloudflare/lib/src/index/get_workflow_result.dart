// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workflow_filter.dart';
import 'get_workflow_schedule.dart';

/// Result data returned by getWorkflow.
class const GetWorkflowResult({
  final String? accountId,
  final String? className,
  final String? createdOn,
  final GetWorkflowFilter? filter,

  /// The ID of this resource.
  final String? id,
  final Map<String, double>? instances,

  /// Jurisdiction where instances of this workflow run and store data. Set when the workflow is created and cannot be changed.
  /// Available values: "eu", "fedramp", "us".
  final String? jurisdiction,
  final String? modifiedOn,
  final String? name,
  final List<GetWorkflowSchedule>? schedules,

  /// Whether the bound Worker was deleted, leaving this Workflow inactive.
  final bool? scriptDeleted,
  final String? scriptName,
  final String? triggeredOn,
  final String? workflowName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'className': ?className,
      'createdOn': ?createdOn,
      'filter': ?filter?.toMap(),
      'id': ?id,
      'instances': ?instances,
      'jurisdiction': ?jurisdiction,
      'modifiedOn': ?modifiedOn,
      'name': ?name,
      'schedules': ?switch (schedules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetWorkflowSchedule, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'scriptDeleted': ?scriptDeleted,
      'scriptName': ?scriptName,
      'triggeredOn': ?triggeredOn,
      'workflowName': ?workflowName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      className: pulumi.decodeOptional(map['className'], pulumi.decodeString),
      createdOn: pulumi.decodeOptional(map['createdOn'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetWorkflowFilter.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instances: pulumi.decodeOptional(
        map['instances'],
        (value) => pulumi.decodeMap(value, pulumi.decodeNumber),
      ),
      jurisdiction: pulumi.decodeOptional(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      modifiedOn: pulumi.decodeOptional(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      schedules: pulumi.decodeOptional(
        map['schedules'],
        (value) => pulumi.decodeObjectList(value, GetWorkflowSchedule.fromMap),
      ),
      scriptDeleted: pulumi.decodeOptional(
        map['scriptDeleted'],
        pulumi.decodeBool,
      ),
      scriptName: pulumi.decodeOptional(map['scriptName'], pulumi.decodeString),
      triggeredOn: pulumi.decodeOptional(
        map['triggeredOn'],
        pulumi.decodeString,
      ),
      workflowName: pulumi.decodeOptional(
        map['workflowName'],
        pulumi.decodeString,
      ),
    );
  }
}
