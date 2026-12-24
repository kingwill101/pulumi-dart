// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_azurestackhci_get_edge_machine_job_args_doc}
/// Arguments for getEdgeMachineJob.
/// {@endtemplate}
/// {@macro pulumi_azurestackhci_get_edge_machine_job_args_doc}
class const GetEdgeMachineJobArgs({
  /// Name of Device
  required final pulumi.Input<String> edgeMachineName,

  /// Name of EdgeMachineJob
  required final pulumi.Input<String> jobsName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'edgeMachineName': edgeMachineName,
      'jobsName': jobsName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      edgeMachineName: pulumi.decodeInput(
        map['edgeMachineName'],
        pulumi.decodeString,
      ),
      jobsName: pulumi.decodeInput(map['jobsName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
