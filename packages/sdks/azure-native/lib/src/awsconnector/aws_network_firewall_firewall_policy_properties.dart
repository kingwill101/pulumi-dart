// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy.dart';
import 'tag.dart';

/// Definition of awsNetworkFirewallFirewallPolicy
class const AwsNetworkFirewallFirewallPolicyProperties({
  /// Property description
  final pulumi.Input<String?>? description,

  /// Property firewallPolicy
  final pulumi.Input<FirewallPolicy?>? firewallPolicy,

  /// A resource ARN.
  final pulumi.Input<String?>? firewallPolicyArn,

  /// Property firewallPolicyId
  final pulumi.Input<String?>? firewallPolicyId,

  /// Property firewallPolicyName
  final pulumi.Input<String?>? firewallPolicyName,

  /// Property tags
  final pulumi.Input<List<Tag>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'firewallPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicy,
            Map<String, dynamic>
          >(firewallPolicy, (value) => value.toMap()),
      'firewallPolicyArn': ?firewallPolicyArn,
      'firewallPolicyId': ?firewallPolicyId,
      'firewallPolicyName': ?firewallPolicyName,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<Tag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) => pulumi.Input.encodeList<Tag, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      firewallPolicy: pulumi.decodeOptionalObjectInput(
        map['firewallPolicy'],
        FirewallPolicy.fromMap,
      ),
      firewallPolicyArn: pulumi.decodeOptionalInput(
        map['firewallPolicyArn'],
        pulumi.decodeString,
      ),
      firewallPolicyId: pulumi.decodeOptionalInput(
        map['firewallPolicyId'],
        pulumi.decodeString,
      ),
      firewallPolicyName: pulumi.decodeOptionalInput(
        map['firewallPolicyName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, Tag.fromMap),
      ),
    );
  }
}
