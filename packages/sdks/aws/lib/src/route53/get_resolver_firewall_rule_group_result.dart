// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getResolverFirewallRuleGroup.
class const GetResolverFirewallRuleGroupResult({
  /// ARN of the rule group.
  final String? arn,

  /// The date and time that the rule group was created, in Unix time format and Coordinated Universal Time (UTC).
  final String? creationTime,

  /// A unique string defined by you to identify the request.
  final String? creatorRequestId,
  final String? firewallRuleGroupId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The date and time that the rule group was last modified, in Unix time format and Coordinated Universal Time (UTC).
  final String? modificationTime,

  /// The name of the rule group.
  final String? name,

  /// The Amazon Web Services account ID for the account that created the rule group. When a rule group is shared with your account, this is the account that has shared the rule group with you.
  final String? ownerId,
  final String? region,

  /// The number of rules in the rule group.
  final int? ruleCount,

  /// Whether the rule group is shared with other Amazon Web Services accounts, or was shared with the current account by another Amazon Web Services account.
  final String? shareStatus,

  /// The status of the rule group.
  final String? status,

  /// Additional information about the status of the rule group, if available.
  final String? statusMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'creationTime': ?creationTime,
      'creatorRequestId': ?creatorRequestId,
      'firewallRuleGroupId': ?firewallRuleGroupId,
      'id': ?id,
      'modificationTime': ?modificationTime,
      'name': ?name,
      'ownerId': ?ownerId,
      'region': ?region,
      'ruleCount': ?ruleCount,
      'shareStatus': ?shareStatus,
      'status': ?status,
      'statusMessage': ?statusMessage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      creatorRequestId: pulumi.decodeOptional(
        map['creatorRequestId'],
        pulumi.decodeString,
      ),
      firewallRuleGroupId: pulumi.decodeOptional(
        map['firewallRuleGroupId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      modificationTime: pulumi.decodeOptional(
        map['modificationTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      ruleCount: pulumi.decodeOptional(map['ruleCount'], pulumi.decodeInt),
      shareStatus: pulumi.decodeOptional(
        map['shareStatus'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeOptional(
        map['statusMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
