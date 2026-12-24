// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_datamigration_get_service_task_args_doc}
/// Arguments for getServiceTask.
/// {@endtemplate}
/// {@macro pulumi_datamigration_get_service_task_args_doc}
class const GetServiceTaskArgs({
  /// Expand the response
  final pulumi.Input<String?>? expand,

  /// Name of the resource group
  required final pulumi.Input<String> groupName,

  /// Name of the service
  required final pulumi.Input<String> serviceName,

  /// Name of the Task
  required final pulumi.Input<String> taskName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'groupName': groupName,
      'serviceName': serviceName,
      'taskName': taskName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      taskName: pulumi.decodeInput(map['taskName'], pulumi.decodeString),
    );
  }
}
