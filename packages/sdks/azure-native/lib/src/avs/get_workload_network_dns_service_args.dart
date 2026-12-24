// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_avs_get_workload_network_dns_service_args_doc}
/// Arguments for getWorkloadNetworkDnsService.
/// {@endtemplate}
/// {@macro pulumi_avs_get_workload_network_dns_service_args_doc}
class const GetWorkloadNetworkDnsServiceArgs({
  /// ID of the DNS service.
  required final pulumi.Input<String> dnsServiceId,

  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsServiceId': dnsServiceId,
      'privateCloudName': privateCloudName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dnsServiceId: pulumi.decodeInput(
        map['dnsServiceId'],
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
