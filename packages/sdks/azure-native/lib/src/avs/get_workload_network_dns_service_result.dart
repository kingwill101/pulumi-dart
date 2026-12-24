// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getWorkloadNetworkDnsService.
class const GetWorkloadNetworkDnsServiceResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Default DNS zone of the DNS Service.
  final String? defaultDnsZone,

  /// Display name of the DNS Service.
  final String? displayName,

  /// DNS service IP of the DNS Service.
  final String? dnsServiceIp,

  /// FQDN zones of the DNS Service.
  final List<String>? fqdnZones,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// DNS Service log level.
  final String? logLevel,

  /// The name of the resource
  final String? name,

  /// The provisioning state
  final String? provisioningState,

  /// NSX revision number.
  final double? revision,

  /// DNS Service status.
  final String? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'defaultDnsZone': ?defaultDnsZone,
      'displayName': ?displayName,
      'dnsServiceIp': ?dnsServiceIp,
      'fqdnZones': ?fqdnZones,
      'id': ?id,
      'logLevel': ?logLevel,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'revision': ?revision,
      'status': ?status,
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
      defaultDnsZone: pulumi.decodeOptional(
        map['defaultDnsZone'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      dnsServiceIp: pulumi.decodeOptional(
        map['dnsServiceIp'],
        pulumi.decodeString,
      ),
      fqdnZones: pulumi.decodeOptional(
        map['fqdnZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      logLevel: pulumi.decodeOptional(map['logLevel'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      revision: pulumi.decodeOptional(map['revision'], pulumi.decodeNumber),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
