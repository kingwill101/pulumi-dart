// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getResolverFirewallDomainList.
class const GetResolverFirewallDomainListResult({
  /// ARN of the firewall domain list.
  final String? arn,

  /// The date and time that the domain list was created, in Unix time format and Coordinated Universal Time (UTC).
  final String? creationTime,

  /// A unique string defined by you to identify the request.
  final String? creatorRequestId,

  /// The number of domain names that are specified in the domain list.
  final int? domainCount,
  final String? firewallDomainListId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The owner of the list, used only for lists that are not managed by you.
  final String? managedOwnerName,

  /// The date and time that the domain list was last modified, in Unix time format and Coordinated Universal Time (UTC).
  final String? modificationTime,

  /// The name of the domain list.
  final String? name,
  final String? region,

  /// The status of the domain list.
  final String? status,

  /// Additional information about the status of the list, if available.
  final String? statusMessage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'creationTime': ?creationTime,
      'creatorRequestId': ?creatorRequestId,
      'domainCount': ?domainCount,
      'firewallDomainListId': ?firewallDomainListId,
      'id': ?id,
      'managedOwnerName': ?managedOwnerName,
      'modificationTime': ?modificationTime,
      'name': ?name,
      'region': ?region,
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
      domainCount: pulumi.decodeOptional(map['domainCount'], pulumi.decodeInt),
      firewallDomainListId: pulumi.decodeOptional(
        map['firewallDomainListId'],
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
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      statusMessage: pulumi.decodeOptional(
        map['statusMessage'],
        pulumi.decodeString,
      ),
    );
  }
}
