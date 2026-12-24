// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dns_settings.dart';
import 'explicit_proxy.dart';
import 'firewall_policy_insights.dart';
import 'firewall_policy_intrusion_detection.dart';
import 'firewall_policy_sku.dart';
import 'firewall_policy_snat.dart';
import 'firewall_policy_sql.dart';
import 'firewall_policy_threat_intel_whitelist.dart';
import 'firewall_policy_transport_security.dart';
import 'managed_service_identity.dart';
import 'sub_resource.dart';

/// {@template pulumi_network_firewall_policy_args_doc}
/// The set of arguments for FirewallPolicy.
/// {@endtemplate}
/// {@macro pulumi_network_firewall_policy_args_doc}
class const FirewallPolicyArgs({
  /// The parent firewall policy from which rules are inherited.
  final pulumi.Input<SubResource?>? basePolicy,

  /// DNS Proxy Settings definition.
  final pulumi.Input<DnsSettings?>? dnsSettings,

  /// Explicit Proxy Settings definition.
  final pulumi.Input<ExplicitProxy?>? explicitProxy,

  /// The name of the Firewall Policy.
  final pulumi.Input<String?>? firewallPolicyName,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The identity of the firewall policy.
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// Insights on Firewall Policy.
  final pulumi.Input<FirewallPolicyInsights?>? insights,

  /// The configuration for Intrusion detection.
  final pulumi.Input<FirewallPolicyIntrusionDetection?>? intrusionDetection,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The Firewall Policy SKU.
  final pulumi.Input<FirewallPolicySku?>? sku,

  /// The private IP addresses/IP ranges to which traffic will not be SNAT.
  final pulumi.Input<FirewallPolicySNAT?>? snat,

  /// SQL Settings definition.
  final pulumi.Input<FirewallPolicySQL?>? sql,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The operation mode for Threat Intelligence.
  final pulumi.Input<dynamic>? threatIntelMode,

  /// ThreatIntel Whitelist for Firewall Policy.
  final pulumi.Input<FirewallPolicyThreatIntelWhitelist?>? threatIntelWhitelist,

  /// TLS Configuration definition.
  final pulumi.Input<FirewallPolicyTransportSecurity?>? transportSecurity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            SubResource,
            Map<String, dynamic>
          >(basePolicy, (value) => value.toMap()),
      'dnsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DnsSettings,
            Map<String, dynamic>
          >(dnsSettings, (value) => value.toMap()),
      'explicitProxy':
          ?pulumi.Input.mapOptionalInputValue<
            ExplicitProxy,
            Map<String, dynamic>
          >(explicitProxy, (value) => value.toMap()),
      'firewallPolicyName': ?firewallPolicyName,
      'id': ?id,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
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
      'resourceGroupName': resourceGroupName,
      'sku':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicySku,
            Map<String, dynamic>
          >(sku, (value) => value.toMap()),
      'snat':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicySNAT,
            Map<String, dynamic>
          >(snat, (value) => value.toMap()),
      'sql':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicySQL,
            Map<String, dynamic>
          >(sql, (value) => value.toMap()),
      'tags': ?tags,
      'threatIntelMode': ?threatIntelMode,
      'threatIntelWhitelist':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicyThreatIntelWhitelist,
            Map<String, dynamic>
          >(threatIntelWhitelist, (value) => value.toMap()),
      'transportSecurity':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicyTransportSecurity,
            Map<String, dynamic>
          >(transportSecurity, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basePolicy: pulumi.decodeOptionalObjectInput(
        map['basePolicy'],
        SubResource.fromMap,
      ),
      dnsSettings: pulumi.decodeOptionalObjectInput(
        map['dnsSettings'],
        DnsSettings.fromMap,
      ),
      explicitProxy: pulumi.decodeOptionalObjectInput(
        map['explicitProxy'],
        ExplicitProxy.fromMap,
      ),
      firewallPolicyName: pulumi.decodeOptionalInput(
        map['firewallPolicyName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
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
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptionalObjectInput(
        map['sku'],
        FirewallPolicySku.fromMap,
      ),
      snat: pulumi.decodeOptionalObjectInput(
        map['snat'],
        FirewallPolicySNAT.fromMap,
      ),
      sql: pulumi.decodeOptionalObjectInput(
        map['sql'],
        FirewallPolicySQL.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      threatIntelMode: pulumi.decodeOptionalInput(
        map['threatIntelMode'],
        (value) => value,
      ),
      threatIntelWhitelist: pulumi.decodeOptionalObjectInput(
        map['threatIntelWhitelist'],
        FirewallPolicyThreatIntelWhitelist.fromMap,
      ),
      transportSecurity: pulumi.decodeOptionalObjectInput(
        map['transportSecurity'],
        FirewallPolicyTransportSecurity.fromMap,
      ),
    );
  }
}
