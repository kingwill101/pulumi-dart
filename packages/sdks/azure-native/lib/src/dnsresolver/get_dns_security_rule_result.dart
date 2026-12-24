// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dns_security_rule_action_response.dart';
import 'sub_resource_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDnsSecurityRule.
class const GetDnsSecurityRuleResult({
  /// The action to take on DNS requests that match the DNS security rule.
  final DnsSecurityRuleActionResponse? action,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// DNS resolver policy domains lists that the DNS security rule applies to.
  final List<SubResourceResponse>? dnsResolverDomainLists,

  /// The state of DNS security rule.
  final String? dnsSecurityRuleState,

  /// ETag of the DNS security rule.
  final String? etag,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The priority of the DNS security rule.
  final int? priority,

  /// The current provisioning state of the DNS security rule. This is a read-only property and any attempt to set this value will be ignored.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?action?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'dnsResolverDomainLists': ?switch (dnsResolverDomainLists) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'dnsSecurityRuleState': ?dnsSecurityRuleState,
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'priority': ?priority,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeNullableObject(
        map['action'],
        DnsSecurityRuleActionResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      dnsResolverDomainLists: pulumi.decodeOptional(
        map['dnsResolverDomainLists'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      dnsSecurityRuleState: pulumi.decodeOptional(
        map['dnsSecurityRuleState'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeInt),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
