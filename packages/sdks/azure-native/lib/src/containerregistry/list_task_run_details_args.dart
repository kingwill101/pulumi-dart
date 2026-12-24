// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_containerregistry_list_task_run_details_args_doc}
/// Arguments for listTaskRunDetails.
/// {@endtemplate}
/// {@macro pulumi_containerregistry_list_task_run_details_args_doc}
class const ListTaskRunDetailsArgs({
  /// The name of the container registry.
  required final pulumi.Input<String> registryName,

  /// The name of the resource group to which the container registry belongs.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the task run.
  required final pulumi.Input<String> taskRunName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'registryName': registryName,
      'resourceGroupName': resourceGroupName,
      'taskRunName': taskRunName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      registryName: pulumi.decodeInput(
        map['registryName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      taskRunName: pulumi.decodeInput(map['taskRunName'], pulumi.decodeString),
    );
  }
}
