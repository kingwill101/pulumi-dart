// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_avs_workload_network_vmgroup_args_doc}
/// The set of arguments for WorkloadNetworkVMGroup.
/// {@endtemplate}
/// {@macro pulumi_avs_workload_network_vmgroup_args_doc}
class const WorkloadNetworkVMGroupArgs({
  /// Display name of the VM group.
  final pulumi.Input<String?>? displayName,

  /// Virtual machine members of this group.
  final pulumi.Input<List<String>?>? members,

  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// NSX revision number.
  final pulumi.Input<double?>? revision,

  /// ID of the VM group.
  final pulumi.Input<String?>? vmGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'members': ?members,
      'privateCloudName': privateCloudName,
      'resourceGroupName': resourceGroupName,
      'revision': ?revision,
      'vmGroupId': ?vmGroupId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      members: pulumi.decodeOptionalInput(
        map['members'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      privateCloudName: pulumi.decodeInput(
        map['privateCloudName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      revision: pulumi.decodeOptionalInput(
        map['revision'],
        pulumi.decodeNumber,
      ),
      vmGroupId: pulumi.decodeOptionalInput(
        map['vmGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
