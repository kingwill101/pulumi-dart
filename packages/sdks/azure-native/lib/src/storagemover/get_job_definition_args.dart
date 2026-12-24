// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storagemover_get_job_definition_args_doc}
/// Arguments for getJobDefinition.
/// {@endtemplate}
/// {@macro pulumi_storagemover_get_job_definition_args_doc}
class const GetJobDefinitionArgs({
  /// The name of the Job Definition resource.
  required final pulumi.Input<String> jobDefinitionName,

  /// The name of the Project resource.
  required final pulumi.Input<String> projectName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Storage Mover resource.
  required final pulumi.Input<String> storageMoverName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jobDefinitionName': jobDefinitionName,
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
      'storageMoverName': storageMoverName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jobDefinitionName: pulumi.decodeInput(
        map['jobDefinitionName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageMoverName: pulumi.decodeInput(
        map['storageMoverName'],
        pulumi.decodeString,
      ),
    );
  }
}
