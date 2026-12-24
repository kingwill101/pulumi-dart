// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_avs_workload_network_dns_zone_args_doc}
/// The set of arguments for WorkloadNetworkDnsZone.
/// {@endtemplate}
/// {@macro pulumi_avs_workload_network_dns_zone_args_doc}
class const WorkloadNetworkDnsZoneArgs({
  /// Display name of the DNS Zone.
  final pulumi.Input<String?>? displayName,

  /// DNS Server IP array of the DNS Zone.
  final pulumi.Input<List<String>?>? dnsServerIps,

  /// Number of DNS Services using the DNS zone.
  final pulumi.Input<double?>? dnsServices,

  /// ID of the DNS zone.
  final pulumi.Input<String?>? dnsZoneId,

  /// Domain names of the DNS Zone.
  final pulumi.Input<List<String>?>? domain,

  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// NSX revision number.
  final pulumi.Input<double?>? revision,

  /// Source IP of the DNS Zone.
  final pulumi.Input<String?>? sourceIp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayName': ?displayName,
      'dnsServerIps': ?dnsServerIps,
      'dnsServices': ?dnsServices,
      'dnsZoneId': ?dnsZoneId,
      'domain': ?domain,
      'privateCloudName': privateCloudName,
      'resourceGroupName': resourceGroupName,
      'revision': ?revision,
      'sourceIp': ?sourceIp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      dnsServerIps: pulumi.decodeOptionalInput(
        map['dnsServerIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dnsServices: pulumi.decodeOptionalInput(
        map['dnsServices'],
        pulumi.decodeNumber,
      ),
      dnsZoneId: pulumi.decodeOptionalInput(
        map['dnsZoneId'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptionalInput(
        map['domain'],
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
      sourceIp: pulumi.decodeOptionalInput(
        map['sourceIp'],
        pulumi.decodeString,
      ),
    );
  }
}
