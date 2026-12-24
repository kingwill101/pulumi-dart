// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'system_data_response.dart';

/// Result data returned by getSecurityRule.
class const GetSecurityRuleResult({
  /// The network traffic is allowed or denied.
  final String? access,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A description for this rule. Restricted to 140 chars.
  final String? description,

  /// The destination address prefixes. CIDR or destination IP ranges.
  final List<String>? destinationAddressPrefixes,

  /// The destination port ranges. Integer or range between 0 and 65535. Asterisk '*' can also be used to match all ports.
  final List<String>? destinationPortRanges,

  /// The direction of the rule. The direction specifies if rule will be evaluated on incoming or outgoing traffic.
  final String? direction,

  /// The extendedLocation of the resource.
  final ExtendedLocationResponse? extendedLocation,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// The priority of the rule. The value can be between 100 and 4096. The priority number must be unique for each rule in the collection. The lower the priority number, the higher the priority of the rule.
  final int? priority,

  /// Network protocol this rule applies to.
  final String? protocol,

  /// Provisioning state of the SR
  final String? provisioningState,

  /// The CIDR or source IP ranges.
  final List<String>? sourceAddressPrefixes,

  /// The source port ranges. Integer or range between 0 and 65535. Asterisk '*' can also be used to match all ports.
  final List<String>? sourcePortRanges,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'access': ?access,
      'azureApiVersion': ?azureApiVersion,
      'description': ?description,
      'destinationAddressPrefixes': ?destinationAddressPrefixes,
      'destinationPortRanges': ?destinationPortRanges,
      'direction': ?direction,
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'name': ?name,
      'priority': ?priority,
      'protocol': ?protocol,
      'provisioningState': ?provisioningState,
      'sourceAddressPrefixes': ?sourceAddressPrefixes,
      'sourcePortRanges': ?sourcePortRanges,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      access: pulumi.decodeOptional(map['access'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      destinationAddressPrefixes: pulumi.decodeOptional(
        map['destinationAddressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destinationPortRanges: pulumi.decodeOptional(
        map['destinationPortRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeInt),
      protocol: pulumi.decodeOptional(map['protocol'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sourceAddressPrefixes: pulumi.decodeOptional(
        map['sourceAddressPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      sourcePortRanges: pulumi.decodeOptional(
        map['sourcePortRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
