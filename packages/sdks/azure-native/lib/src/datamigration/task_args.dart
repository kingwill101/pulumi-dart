// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datamigration_task_args_doc}
/// The set of arguments for Task.
/// {@endtemplate}
/// {@macro pulumi_datamigration_task_args_doc}
class const TaskArgs({
  /// Name of the resource group
  required final pulumi.Input<String> groupName,

  /// Name of the project
  required final pulumi.Input<String> projectName,

  /// Custom task properties
  final pulumi.Input<dynamic>? properties,

  /// Name of the service
  required final pulumi.Input<String> serviceName,

  /// Name of the Task
  final pulumi.Input<String?>? taskName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupName': groupName,
      'projectName': projectName,
      'properties': ?properties,
      'serviceName': serviceName,
      'taskName': ?taskName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      taskName: pulumi.decodeOptionalInput(
        map['taskName'],
        pulumi.decodeString,
      ),
    );
  }
}
