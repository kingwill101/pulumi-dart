// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_avs_workload_network_dns_service_args_doc}
/// The set of arguments for WorkloadNetworkDnsService.
/// {@endtemplate}
/// {@macro pulumi_avs_workload_network_dns_service_args_doc}
class const WorkloadNetworkDnsServiceArgs({
  /// Default DNS zone of the DNS Service.
  final pulumi.Input<String?>? defaultDnsZone,

  /// Display name of the DNS Service.
  final pulumi.Input<String?>? displayName,

  /// ID of the DNS service.
  final pulumi.Input<String?>? dnsServiceId,

  /// DNS service IP of the DNS Service.
  final pulumi.Input<String?>? dnsServiceIp,

  /// FQDN zones of the DNS Service.
  final pulumi.Input<List<String>?>? fqdnZones,

  /// DNS Service log level.
  final pulumi.Input<dynamic>? logLevel,

  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// NSX revision number.
  final pulumi.Input<double?>? revision,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultDnsZone': ?defaultDnsZone,
      'displayName': ?displayName,
      'dnsServiceId': ?dnsServiceId,
      'dnsServiceIp': ?dnsServiceIp,
      'fqdnZones': ?fqdnZones,
      'logLevel': ?logLevel,
      'privateCloudName': privateCloudName,
      'resourceGroupName': resourceGroupName,
      'revision': ?revision,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultDnsZone: pulumi.decodeOptionalInput(
        map['defaultDnsZone'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      dnsServiceId: pulumi.decodeOptionalInput(
        map['dnsServiceId'],
        pulumi.decodeString,
      ),
      dnsServiceIp: pulumi.decodeOptionalInput(
        map['dnsServiceIp'],
        pulumi.decodeString,
      ),
      fqdnZones: pulumi.decodeOptionalInput(
        map['fqdnZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      logLevel: pulumi.decodeOptionalInput(map['logLevel'], (value) => value),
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
    );
  }
}
