// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dns_settings_response.dart';
import 'explicit_proxy_response.dart';
import 'firewall_policy_insights_response.dart';
import 'firewall_policy_intrusion_detection_response.dart';
import 'firewall_policy_snatresponse.dart';
import 'firewall_policy_sqlresponse.dart';
import 'firewall_policy_threat_intel_whitelist_response.dart';
import 'sub_resource_response.dart';

/// Result data returned by getFirewallPolicyDraft.
class const GetFirewallPolicyDraftResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The parent firewall policy from which rules are inherited.
  final SubResourceResponse? basePolicy,

  /// DNS Proxy Settings definition.
  final DnsSettingsResponse? dnsSettings,

  /// Explicit Proxy Settings definition.
  final ExplicitProxyResponse? explicitProxy,

  /// Resource ID.
  final String? id,

  /// Insights on Firewall Policy.
  final FirewallPolicyInsightsResponse? insights,

  /// The configuration for Intrusion detection.
  final FirewallPolicyIntrusionDetectionResponse? intrusionDetection,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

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

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'basePolicy': ?basePolicy?.toMap(),
      'dnsSettings': ?dnsSettings?.toMap(),
      'explicitProxy': ?explicitProxy?.toMap(),
      'id': ?id,
      'insights': ?insights?.toMap(),
      'intrusionDetection': ?intrusionDetection?.toMap(),
      'location': ?location,
      'name': ?name,
      'snat': ?snat?.toMap(),
      'sql': ?sql?.toMap(),
      'tags': ?tags,
      'threatIntelMode': ?threatIntelMode,
      'threatIntelWhitelist': ?threatIntelWhitelist?.toMap(),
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
      dnsSettings: pulumi.decodeNullableObject(
        map['dnsSettings'],
        DnsSettingsResponse.fromMap,
      ),
      explicitProxy: pulumi.decodeNullableObject(
        map['explicitProxy'],
        ExplicitProxyResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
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
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
