// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_workflows_result_schedule.dart';

class const GetWorkflowsResult({
  required final pulumi.Input<String> className,
  required final pulumi.Input<String> createdOn,
  required final pulumi.Input<String> id,
  required final pulumi.Input<Map<String, double>> instances,

  /// Jurisdiction where instances of this workflow run and store data. Set when the workflow is created and cannot be changed.
  /// Available values: "eu", "fedramp", "us".
  required final pulumi.Input<String> jurisdiction,
  required final pulumi.Input<String> modifiedOn,
  required final pulumi.Input<String> name,
  required final pulumi.Input<List<GetWorkflowsResultSchedule>> schedules,

  /// Whether the bound Worker was deleted, leaving this Workflow inactive.
  required final pulumi.Input<bool> scriptDeleted,
  required final pulumi.Input<String> scriptName,
  required final pulumi.Input<String> triggeredOn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'className': className,
      'createdOn': createdOn,
      'id': id,
      'instances': instances,
      'jurisdiction': jurisdiction,
      'modifiedOn': modifiedOn,
      'name': name,
      'schedules':
          pulumi.Input.mapInputValue<
            List<GetWorkflowsResultSchedule>,
            List<Map<String, dynamic>>
          >(
            schedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkflowsResultSchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'scriptDeleted': scriptDeleted,
      'scriptName': scriptName,
      'triggeredOn': triggeredOn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      className: pulumi.decodeInput(map['className'], pulumi.decodeString),
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      instances: pulumi.decodeInput(
        map['instances'],
        (value) => pulumi.decodeMap(value, pulumi.decodeNumber),
      ),
      jurisdiction: pulumi.decodeInput(
        map['jurisdiction'],
        pulumi.decodeString,
      ),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      schedules: pulumi.decodeInput(
        map['schedules'],
        (value) =>
            pulumi.decodeObjectList(value, GetWorkflowsResultSchedule.fromMap),
      ),
      scriptDeleted: pulumi.decodeInput(
        map['scriptDeleted'],
        pulumi.decodeBool,
      ),
      scriptName: pulumi.decodeInput(map['scriptName'], pulumi.decodeString),
      triggeredOn: pulumi.decodeInput(map['triggeredOn'], pulumi.decodeString),
    );
  }
}
