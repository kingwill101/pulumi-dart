// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cdn_endpoint_response.dart';
import 'custom_rule_list_response.dart';
import 'managed_rule_set_list_response.dart';
import 'policy_settings_response.dart';
import 'rate_limit_rule_list_response.dart';
import 'sku_response.dart';
import 'system_data_response.dart';

/// Result data returned by getPolicy.
class const GetPolicyResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Describes custom rules inside the policy.
  final CustomRuleListResponse? customRules,

  /// Describes Azure CDN endpoints associated with this Web Application Firewall policy.
  final List<CdnEndpointResponse>? endpointLinks,

  /// Gets a unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Key-Value pair representing additional properties for Web Application Firewall policy.
  final Map<String, String>? extendedProperties,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// Describes managed rules inside the policy.
  final ManagedRuleSetListResponse? managedRules,

  /// The name of the resource
  final String? name,

  /// Describes  policySettings for policy
  final PolicySettingsResponse? policySettings,

  /// Provisioning state of the WebApplicationFirewallPolicy.
  final String? provisioningState,

  /// Describes rate limit rules inside the policy.
  final RateLimitRuleListResponse? rateLimitRules,

  /// Resource status of the policy.
  final String? resourceState,

  /// The pricing tier (defines a CDN provider, feature list and rate) of the CdnWebApplicationFirewallPolicy.
  final SkuResponse? sku,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'customRules': ?customRules?.toMap(),
      'endpointLinks': ?switch (endpointLinks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<CdnEndpointResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'etag': ?etag,
      'extendedProperties': ?extendedProperties,
      'id': ?id,
      'location': ?location,
      'managedRules': ?managedRules?.toMap(),
      'name': ?name,
      'policySettings': ?policySettings?.toMap(),
      'provisioningState': ?provisioningState,
      'rateLimitRules': ?rateLimitRules?.toMap(),
      'resourceState': ?resourceState,
      'sku': ?sku?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      customRules: pulumi.decodeNullableObject(
        map['customRules'],
        CustomRuleListResponse.fromMap,
      ),
      endpointLinks: pulumi.decodeOptional(
        map['endpointLinks'],
        (value) => pulumi.decodeObjectList(value, CdnEndpointResponse.fromMap),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      extendedProperties: pulumi.decodeOptional(
        map['extendedProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      managedRules: pulumi.decodeNullableObject(
        map['managedRules'],
        ManagedRuleSetListResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      policySettings: pulumi.decodeNullableObject(
        map['policySettings'],
        PolicySettingsResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      rateLimitRules: pulumi.decodeNullableObject(
        map['rateLimitRules'],
        RateLimitRuleListResponse.fromMap,
      ),
      resourceState: pulumi.decodeOptional(
        map['resourceState'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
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
