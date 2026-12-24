// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_rule_list_response.dart';
import 'frontend_endpoint_link_response.dart';
import 'managed_rule_set_list_response.dart';
import 'policy_settings_response.dart';
import 'routing_rule_link_response.dart';
import 'security_policy_link_response.dart';
import 'sku_response.dart';

/// Result data returned by getPolicy.
class const GetPolicyResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Describes custom rules inside the policy.
  final CustomRuleListResponse? customRules,

  /// Gets a unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Describes Frontend Endpoints associated with this Web Application Firewall policy.
  final List<FrontendEndpointLinkResponse>? frontendEndpointLinks,

  /// Resource ID.
  final String? id,

  /// Resource location.
  final String? location,

  /// Describes managed rules inside the policy.
  final ManagedRuleSetListResponse? managedRules,

  /// Resource name.
  final String? name,

  /// Describes settings for the policy.
  final PolicySettingsResponse? policySettings,

  /// Provisioning state of the policy.
  final String? provisioningState,

  /// Resource status of the policy.
  final String? resourceState,

  /// Describes Routing Rules associated with this Web Application Firewall policy.
  final List<RoutingRuleLinkResponse>? routingRuleLinks,

  /// Describes Security Policy associated with this Web Application Firewall policy.
  final List<SecurityPolicyLinkResponse>? securityPolicyLinks,

  /// The pricing tier of web application firewall policy. Defaults to Classic_AzureFrontDoor if not specified.
  final SkuResponse? sku,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'customRules': ?customRules?.toMap(),
      'etag': ?etag,
      'frontendEndpointLinks': ?switch (frontendEndpointLinks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            FrontendEndpointLinkResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'location': ?location,
      'managedRules': ?managedRules?.toMap(),
      'name': ?name,
      'policySettings': ?policySettings?.toMap(),
      'provisioningState': ?provisioningState,
      'resourceState': ?resourceState,
      'routingRuleLinks': ?switch (routingRuleLinks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RoutingRuleLinkResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'securityPolicyLinks': ?switch (securityPolicyLinks) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SecurityPolicyLinkResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sku': ?sku?.toMap(),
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
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      frontendEndpointLinks: pulumi.decodeOptional(
        map['frontendEndpointLinks'],
        (value) => pulumi.decodeObjectList(
          value,
          FrontendEndpointLinkResponse.fromMap,
        ),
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
      resourceState: pulumi.decodeOptional(
        map['resourceState'],
        pulumi.decodeString,
      ),
      routingRuleLinks: pulumi.decodeOptional(
        map['routingRuleLinks'],
        (value) =>
            pulumi.decodeObjectList(value, RoutingRuleLinkResponse.fromMap),
      ),
      securityPolicyLinks: pulumi.decodeOptional(
        map['securityPolicyLinks'],
        (value) =>
            pulumi.decodeObjectList(value, SecurityPolicyLinkResponse.fromMap),
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
