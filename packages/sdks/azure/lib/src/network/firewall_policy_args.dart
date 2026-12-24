// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_dns.dart';
import 'firewall_policy_explicit_proxy.dart';
import 'firewall_policy_identity.dart';
import 'firewall_policy_insights.dart';
import 'firewall_policy_intrusion_detection.dart';
import 'firewall_policy_threat_intelligence_allowlist.dart';
import 'firewall_policy_tls_certificate.dart';

/// {@template pulumi_network_firewall_policy_firewall_policy_args_doc}
/// The set of arguments for FirewallPolicy.
/// {@endtemplate}
/// {@macro pulumi_network_firewall_policy_firewall_policy_args_doc}
class const FirewallPolicyArgs({
  /// Whether enable auto learn private ip range.
  final pulumi.Input<bool?>? autoLearnPrivateRangesEnabled,

  /// The ID of the base Firewall Policy.
  final pulumi.Input<String?>? basePolicyId,

  /// A `dns` block as defined below.
  final pulumi.Input<FirewallPolicyDns?>? dns,

  /// A `explicitProxy` block as defined below.
  final pulumi.Input<FirewallPolicyExplicitProxy?>? explicitProxy,

  /// An `identity` block as defined below.
  final pulumi.Input<FirewallPolicyIdentity?>? identity,

  /// An `insights` block as defined below.
  final pulumi.Input<FirewallPolicyInsights?>? insights,

  /// A `intrusionDetection` block as defined below.
  final pulumi.Input<FirewallPolicyIntrusionDetection?>? intrusionDetection,

  /// The Azure Region where the Firewall Policy should exist. Changing this forces a new Firewall Policy to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Firewall Policy. Changing this forces a new Firewall Policy to be created.
  final pulumi.Input<String?>? name,

  /// A list of private IP ranges to which traffic will not be SNAT.
  final pulumi.Input<List<String>?>? privateIpRanges,

  /// The name of the Resource Group where the Firewall Policy should exist. Changing this forces a new Firewall Policy to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The SKU Tier of the Firewall Policy. Possible values are `Standard`, `Premium` and `Basic`. Defaults to `Standard`. Changing this forces a new Firewall Policy to be created.
  final pulumi.Input<String?>? sku,

  /// Whether SQL Redirect traffic filtering is allowed. Enabling this flag requires no rule using ports between `11000`-`11999`.
  final pulumi.Input<bool?>? sqlRedirectAllowed,

  /// A mapping of tags which should be assigned to the Firewall Policy.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A `threatIntelligenceAllowlist` block as defined below.
  final pulumi.Input<FirewallPolicyThreatIntelligenceAllowlist?>?
  threatIntelligenceAllowlist,

  /// The operation mode for Threat Intelligence. Possible values are `Alert`, `Deny` and `Off`. Defaults to `Alert`.
  final pulumi.Input<String?>? threatIntelligenceMode,

  /// A `tlsCertificate` block as defined below.
  final pulumi.Input<FirewallPolicyTlsCertificate?>? tlsCertificate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoLearnPrivateRangesEnabled': ?autoLearnPrivateRangesEnabled,
      'basePolicyId': ?basePolicyId,
      'dns':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicyDns,
            Map<String, dynamic>
          >(dns, (value) => value.toMap()),
      'explicitProxy':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicyExplicitProxy,
            Map<String, dynamic>
          >(explicitProxy, (value) => value.toMap()),
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicyIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'insights':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicyInsights,
            Map<String, dynamic>
          >(insights, (value) => value.toMap()),
      'intrusionDetection':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicyIntrusionDetection,
            Map<String, dynamic>
          >(intrusionDetection, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'privateIpRanges': ?privateIpRanges,
      'resourceGroupName': resourceGroupName,
      'sku': ?sku,
      'sqlRedirectAllowed': ?sqlRedirectAllowed,
      'tags': ?tags,
      'threatIntelligenceAllowlist':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicyThreatIntelligenceAllowlist,
            Map<String, dynamic>
          >(threatIntelligenceAllowlist, (value) => value.toMap()),
      'threatIntelligenceMode': ?threatIntelligenceMode,
      'tlsCertificate':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicyTlsCertificate,
            Map<String, dynamic>
          >(tlsCertificate, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoLearnPrivateRangesEnabled: pulumi.decodeOptionalInput(
        map['autoLearnPrivateRangesEnabled'],
        pulumi.decodeBool,
      ),
      basePolicyId: pulumi.decodeOptionalInput(
        map['basePolicyId'],
        pulumi.decodeString,
      ),
      dns: pulumi.decodeOptionalObjectInput(
        map['dns'],
        FirewallPolicyDns.fromMap,
      ),
      explicitProxy: pulumi.decodeOptionalObjectInput(
        map['explicitProxy'],
        FirewallPolicyExplicitProxy.fromMap,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        FirewallPolicyIdentity.fromMap,
      ),
      insights: pulumi.decodeOptionalObjectInput(
        map['insights'],
        FirewallPolicyInsights.fromMap,
      ),
      intrusionDetection: pulumi.decodeOptionalObjectInput(
        map['intrusionDetection'],
        FirewallPolicyIntrusionDetection.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      privateIpRanges: pulumi.decodeOptionalInput(
        map['privateIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalInput(map['sku'], pulumi.decodeString),
      sqlRedirectAllowed: pulumi.decodeOptionalInput(
        map['sqlRedirectAllowed'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      threatIntelligenceAllowlist: pulumi.decodeOptionalObjectInput(
        map['threatIntelligenceAllowlist'],
        FirewallPolicyThreatIntelligenceAllowlist.fromMap,
      ),
      threatIntelligenceMode: pulumi.decodeOptionalInput(
        map['threatIntelligenceMode'],
        pulumi.decodeString,
      ),
      tlsCertificate: pulumi.decodeOptionalObjectInput(
        map['tlsCertificate'],
        FirewallPolicyTlsCertificate.fromMap,
      ),
    );
  }
}
