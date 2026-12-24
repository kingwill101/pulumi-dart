// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_avs_get_workload_network_public_ipargs_doc}
/// Arguments for getWorkloadNetworkPublicIP.
/// {@endtemplate}
/// {@macro pulumi_avs_get_workload_network_public_ipargs_doc}
class const GetWorkloadNetworkPublicIPArgs({
  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// ID of the DNS zone.
  required final pulumi.Input<String> publicIPId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateCloudName': privateCloudName,
      'publicIPId': publicIPId,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateCloudName: pulumi.decodeInput(
        map['privateCloudName'],
        pulumi.decodeString,
      ),
      publicIPId: pulumi.decodeInput(map['publicIPId'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
