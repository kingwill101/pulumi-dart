// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_avs_get_workload_network_dns_zone_args_doc}
/// Arguments for getWorkloadNetworkDnsZone.
/// {@endtemplate}
/// {@macro pulumi_avs_get_workload_network_dns_zone_args_doc}
class const GetWorkloadNetworkDnsZoneArgs({
  /// ID of the DNS zone.
  required final pulumi.Input<String> dnsZoneId,

  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsZoneId': dnsZoneId,
      'privateCloudName': privateCloudName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsZoneId: pulumi.decodeInput(map['dnsZoneId'], pulumi.decodeString),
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
