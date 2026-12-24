// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getWorkloadNetworkDnsZone.
class const GetWorkloadNetworkDnsZoneResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Display name of the DNS Zone.
  final String? displayName,

  /// DNS Server IP array of the DNS Zone.
  final List<String>? dnsServerIps,

  /// Number of DNS Services using the DNS zone.
  final double? dnsServices,

  /// Domain names of the DNS Zone.
  final List<String>? domain,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// The provisioning state
  final String? provisioningState,

  /// NSX revision number.
  final double? revision,

  /// Source IP of the DNS Zone.
  final String? sourceIp,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'displayName': ?displayName,
      'dnsServerIps': ?dnsServerIps,
      'dnsServices': ?dnsServices,
      'domain': ?domain,
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'revision': ?revision,
      'sourceIp': ?sourceIp,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      dnsServerIps: pulumi.decodeOptional(
        map['dnsServerIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dnsServices: pulumi.decodeOptional(
        map['dnsServices'],
        pulumi.decodeNumber,
      ),
      domain: pulumi.decodeOptional(
        map['domain'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      revision: pulumi.decodeOptional(map['revision'], pulumi.decodeNumber),
      sourceIp: pulumi.decodeOptional(map['sourceIp'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
