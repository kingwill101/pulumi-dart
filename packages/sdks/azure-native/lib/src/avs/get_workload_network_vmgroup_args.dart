// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_avs_get_workload_network_vmgroup_args_doc}
/// Arguments for getWorkloadNetworkVMGroup.
/// {@endtemplate}
/// {@macro pulumi_avs_get_workload_network_vmgroup_args_doc}
class const GetWorkloadNetworkVMGroupArgs({
  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// ID of the VM group.
  required final pulumi.Input<String> vmGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateCloudName': privateCloudName,
      'resourceGroupName': resourceGroupName,
      'vmGroupId': vmGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateCloudName: pulumi.decodeInput(
        map['privateCloudName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      vmGroupId: pulumi.decodeInput(map['vmGroupId'], pulumi.decodeString),
    );
  }
}
