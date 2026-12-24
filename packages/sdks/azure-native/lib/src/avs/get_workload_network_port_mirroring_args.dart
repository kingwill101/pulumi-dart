// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_avs_get_workload_network_port_mirroring_args_doc}
/// Arguments for getWorkloadNetworkPortMirroring.
/// {@endtemplate}
/// {@macro pulumi_avs_get_workload_network_port_mirroring_args_doc}
class const GetWorkloadNetworkPortMirroringArgs({
  /// ID of the NSX port mirroring profile.
  required final pulumi.Input<String> portMirroringId,

  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'portMirroringId': portMirroringId,
      'privateCloudName': privateCloudName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      portMirroringId: pulumi.decodeInput(
        map['portMirroringId'],
        pulumi.decodeString,
      ),
      privateCloudName: pulumi.decodeInput(
        map['privateCloudName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
