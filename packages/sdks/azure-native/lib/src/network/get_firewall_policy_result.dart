// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dns_settings_response.dart';
import 'explicit_proxy_response.dart';
import 'firewall_policy_insights_response.dart';
import 'firewall_policy_intrusion_detection_response.dart';
import 'firewall_policy_sku_response.dart';
import 'firewall_policy_snatresponse.dart';
import 'firewall_policy_sqlresponse.dart';
import 'firewall_policy_threat_intel_whitelist_response.dart';
import 'firewall_policy_transport_security_response.dart';
import 'managed_service_identity_response.dart';
import 'sub_resource_response.dart';

/// Result data returned by getFirewallPolicy.
class const GetFirewallPolicyResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The parent firewall policy from which rules are inherited.
  final SubResourceResponse? basePolicy,

  /// List of references to Child Firewall Policies.
  final List<SubResourceResponse>? childPolicies,

  /// DNS Proxy Settings definition.
  final DnsSettingsResponse? dnsSettings,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Explicit Proxy Settings definition.
  final ExplicitProxyResponse? explicitProxy,

  /// List of references to Azure Firewalls that this Firewall Policy is associated with.
  final List<SubResourceResponse>? firewalls,

  /// Resource ID.
  final String? id,

  /// The identity of the firewall policy.
  final ManagedServiceIdentityResponse? identity,

  /// Insights on Firewall Policy.
  final FirewallPolicyInsightsResponse? insights,

  /// The configuration for Intrusion detection.
  final FirewallPolicyIntrusionDetectionResponse? intrusionDetection,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// The provisioning state of the firewall policy resource.
  final String? provisioningState,

  /// List of references to FirewallPolicyRuleCollectionGroups.
  final List<SubResourceResponse>? ruleCollectionGroups,

  /// A read-only string that represents the size of the FirewallPolicyPropertiesFormat in MB. (ex 0.5MB)
  final String? size,

  /// The Firewall Policy SKU.
  final FirewallPolicySkuResponse? sku,

  /// The private IP addresses/IP ranges to which traffic will not be SNAT.
  final FirewallPolicySNATResponse? snat,

  /// SQL Settings definition.
  final FirewallPolicySQLResponse? sql,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The operation mode for Threat Intelligence.
  final String? threatIntelMode,

  /// ThreatIntel Whitelist for Firewall Policy.
  final FirewallPolicyThreatIntelWhitelistResponse? threatIntelWhitelist,

  /// TLS Configuration definition.
  final FirewallPolicyTransportSecurityResponse? transportSecurity,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'basePolicy': ?basePolicy?.toMap(),
      'childPolicies': ?switch (childPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'dnsSettings': ?dnsSettings?.toMap(),
      'etag': ?etag,
      'explicitProxy': ?explicitProxy?.toMap(),
      'firewalls': ?switch (firewalls) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'identity': ?identity?.toMap(),
      'insights': ?insights?.toMap(),
      'intrusionDetection': ?intrusionDetection?.toMap(),
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'ruleCollectionGroups': ?switch (ruleCollectionGroups) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubResourceResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'size': ?size,
      'sku': ?sku?.toMap(),
      'snat': ?snat?.toMap(),
      'sql': ?sql?.toMap(),
      'tags': ?tags,
      'threatIntelMode': ?threatIntelMode,
      'threatIntelWhitelist': ?threatIntelWhitelist?.toMap(),
      'transportSecurity': ?transportSecurity?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      basePolicy: pulumi.decodeNullableObject(
        map['basePolicy'],
        SubResourceResponse.fromMap,
      ),
      childPolicies: pulumi.decodeOptional(
        map['childPolicies'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      dnsSettings: pulumi.decodeNullableObject(
        map['dnsSettings'],
        DnsSettingsResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      explicitProxy: pulumi.decodeNullableObject(
        map['explicitProxy'],
        ExplicitProxyResponse.fromMap,
      ),
      firewalls: pulumi.decodeOptional(
        map['firewalls'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      insights: pulumi.decodeNullableObject(
        map['insights'],
        FirewallPolicyInsightsResponse.fromMap,
      ),
      intrusionDetection: pulumi.decodeNullableObject(
        map['intrusionDetection'],
        FirewallPolicyIntrusionDetectionResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      ruleCollectionGroups: pulumi.decodeOptional(
        map['ruleCollectionGroups'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      size: pulumi.decodeOptional(map['size'], pulumi.decodeString),
      sku: pulumi.decodeNullableObject(
        map['sku'],
        FirewallPolicySkuResponse.fromMap,
      ),
      snat: pulumi.decodeNullableObject(
        map['snat'],
        FirewallPolicySNATResponse.fromMap,
      ),
      sql: pulumi.decodeNullableObject(
        map['sql'],
        FirewallPolicySQLResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      threatIntelMode: pulumi.decodeOptional(
        map['threatIntelMode'],
        pulumi.decodeString,
      ),
      threatIntelWhitelist: pulumi.decodeNullableObject(
        map['threatIntelWhitelist'],
        FirewallPolicyThreatIntelWhitelistResponse.fromMap,
      ),
      transportSecurity: pulumi.decodeNullableObject(
        map['transportSecurity'],
        FirewallPolicyTransportSecurityResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
