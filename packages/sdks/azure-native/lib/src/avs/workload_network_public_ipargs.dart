// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_avs_workload_network_public_ipargs_doc}
/// The set of arguments for WorkloadNetworkPublicIP.
/// {@endtemplate}
/// {@macro pulumi_avs_workload_network_public_ipargs_doc}
class const WorkloadNetworkPublicIPArgs({
  /// Display name of the Public IP Block.
  final pulumi.Input<String?>? displayName,

  /// Number of Public IPs requested.
  final pulumi.Input<double?>? numberOfPublicIPs,

  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// ID of the DNS zone.
  final pulumi.Input<String?>? publicIPId,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'numberOfPublicIPs': ?numberOfPublicIPs,
      'privateCloudName': privateCloudName,
      'publicIPId': ?publicIPId,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      numberOfPublicIPs: pulumi.decodeOptionalInput(
        map['numberOfPublicIPs'],
        pulumi.decodeNumber,
      ),
      privateCloudName: pulumi.decodeInput(
        map['privateCloudName'],
        pulumi.decodeString,
      ),
      publicIPId: pulumi.decodeOptionalInput(
        map['publicIPId'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
