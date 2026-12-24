// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_firewall_policy_firewall_policy.dart';

/// Result data returned by getFirewallPolicy.
class const GetFirewallPolicyResult({
  final String? arn,

  /// Description of the firewall policy.
  final String? description,

  /// Configuration block describing the rule groups and policy actions in the firewall policy. See `firewallPolicy` Block below.
  final List<GetFirewallPolicyFirewallPolicy>? firewallPolicies,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? region,

  /// Key-value tags for the firewall policy.
  final Map<String, String>? tags,

  /// Token used for optimistic locking.
  final String? updateToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'firewallPolicies': ?switch (firewallPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFirewallPolicyFirewallPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'updateToken': ?updateToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      firewallPolicies: pulumi.decodeOptional(
        map['firewallPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFirewallPolicyFirewallPolicy.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updateToken: pulumi.decodeOptional(
        map['updateToken'],
        pulumi.decodeString,
      ),
    );
  }
}
