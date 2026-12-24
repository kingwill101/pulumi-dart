// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getResolverFirewallRuleGroupAssociation.
class const GetResolverFirewallRuleGroupAssociationResult({
  /// ARN of the firewall rule group association.
  final String? arn,

  /// The date and time that the association was created, in Unix time format and Coordinated Universal Time (UTC).
  final String? creationTime,

  /// A unique string defined by you to identify the request.
  final String? creatorRequestId,
  final String? firewallRuleGroupAssociationId,

  /// The unique identifier of the firewall rule group.
  final String? firewallRuleGroupId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The owner of the association, used only for associations that are not managed by you.
  final String? managedOwnerName,

  /// The date and time that the association was last modified, in Unix time format and Coordinated Universal Time (UTC).
  final String? modificationTime,

  /// If enabled, this setting disallows modification or removal of the association, to help prevent against accidentally altering DNS firewall protections.
  final String? mutationProtection,

  /// The name of the association.
  final String? name,

  /// The setting that determines the processing order of the rule group among the rule groups that are associated with a single VPC.
  final int? priority,
  final String? region,

  /// The current status of the association.
  final String? status,

  /// Additional information about the status of the response, if available.
  final String? statusMessage,

  /// The unique identifier of the VPC that is associated with the rule group.
  final String? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'creationTime': ?creationTime,
      'creatorRequestId': ?creatorRequestId,
      'firewallRuleGroupAssociationId': ?firewallRuleGroupAssociationId,
      'firewallRuleGroupId': ?firewallRuleGroupId,
      'id': ?id,
      'managedOwnerName': ?managedOwnerName,
      'modificationTime': ?modificationTime,
      'mutationProtection': ?mutationProtection,
      'name': ?name,
      'priority': ?priority,
      'region': ?region,
      'status': ?status,
      'statusMessage': ?statusMessage,
      'vpcId': ?vpcId,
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
      firewallRuleGroupAssociationId: pulumi.decodeOptional(
        map['firewallRuleGroupAssociationId'],
        pulumi.decodeString,
      ),
      firewallRuleGroupId: pulumi.decodeOptional(
        map['firewallRuleGroupId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      managedOwnerName: pulumi.decodeOptional(
        map['managedOwnerName'],
        pulumi.decodeString,
      ),
      modificationTime: pulumi.decodeOptional(
        map['modificationTime'],
        pulumi.decodeString,
      ),
      mutationProtection: pulumi.decodeOptional(
        map['mutationProtection'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      priority: pulumi.decodeOptional(map['priority'], pulumi.decodeInt),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeOptional(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeOptional(map['vpcId'], pulumi.decodeString),
    );
  }
}
