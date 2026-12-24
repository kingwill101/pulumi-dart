// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_firewall_policy_dn.dart';
import 'get_firewall_policy_threat_intelligence_allowlist.dart';

/// Result data returned by getFirewallPolicy.
class const GetFirewallPolicyResult({
  final String? basePolicyId,
  final List<String>? childPolicies,
  final List<GetFirewallPolicyDn>? dns,
  final List<String>? firewalls,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? name,
  final String? resourceGroupName,
  final List<String>? ruleCollectionGroups,

  /// A mapping of tags assigned to the Firewall Policy.
  final Map<String, String>? tags,
  final List<GetFirewallPolicyThreatIntelligenceAllowlist>?
  threatIntelligenceAllowlists,
  final String? threatIntelligenceMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basePolicyId': ?basePolicyId,
      'childPolicies': ?childPolicies,
      'dns': ?switch (dns) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetFirewallPolicyDn, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'firewalls': ?firewalls,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'ruleCollectionGroups': ?ruleCollectionGroups,
      'tags': ?tags,
      'threatIntelligenceAllowlists': ?switch (threatIntelligenceAllowlists) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFirewallPolicyThreatIntelligenceAllowlist,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'threatIntelligenceMode': ?threatIntelligenceMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basePolicyId: pulumi.decodeOptional(
        map['basePolicyId'],
        pulumi.decodeString,
      ),
      childPolicies: pulumi.decodeOptional(
        map['childPolicies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dns: pulumi.decodeOptional(
        map['dns'],
        (value) => pulumi.decodeObjectList(value, GetFirewallPolicyDn.fromMap),
      ),
      firewalls: pulumi.decodeOptional(
        map['firewalls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      ruleCollectionGroups: pulumi.decodeOptional(
        map['ruleCollectionGroups'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      threatIntelligenceAllowlists: pulumi.decodeOptional(
        map['threatIntelligenceAllowlists'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFirewallPolicyThreatIntelligenceAllowlist.fromMap,
        ),
      ),
      threatIntelligenceMode: pulumi.decodeOptional(
        map['threatIntelligenceMode'],
        pulumi.decodeString,
      ),
    );
  }
}
