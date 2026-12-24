// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'nwrule_set_ip_rules_response.dart';
import 'nwrule_set_virtual_network_rules_response.dart';
import 'system_data_response.dart';

/// Result data returned by getNamespaceNetworkRuleSet.
class const GetNamespaceNetworkRuleSetResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Default Action for Network Rule Set
  final String? defaultAction,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// List of IpRules
  final List<NWRuleSetIpRulesResponse>? ipRules,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// This determines if traffic is allowed over public network. By default it is enabled.
  final String? publicNetworkAccess,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Value that indicates whether Trusted Service Access is Enabled or not.
  final bool? trustedServiceAccessEnabled,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// List VirtualNetwork Rules
  final List<NWRuleSetVirtualNetworkRulesResponse>? virtualNetworkRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'defaultAction': ?defaultAction,
      'id': ?id,
      'ipRules': ?switch (ipRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NWRuleSetIpRulesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'publicNetworkAccess': ?publicNetworkAccess,
      'systemData': ?systemData?.toMap(),
      'trustedServiceAccessEnabled': ?trustedServiceAccessEnabled,
      'type': ?type,
      'virtualNetworkRules': ?switch (virtualNetworkRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NWRuleSetVirtualNetworkRulesResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      defaultAction: pulumi.decodeOptional(
        map['defaultAction'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipRules: pulumi.decodeOptional(
        map['ipRules'],
        (value) =>
            pulumi.decodeObjectList(value, NWRuleSetIpRulesResponse.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      trustedServiceAccessEnabled: pulumi.decodeOptional(
        map['trustedServiceAccessEnabled'],
        pulumi.decodeBool,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      virtualNetworkRules: pulumi.decodeOptional(
        map['virtualNetworkRules'],
        (value) => pulumi.decodeObjectList(
          value,
          NWRuleSetVirtualNetworkRulesResponse.fromMap,
        ),
      ),
    );
  }
}
