// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDomain.
class const GetDomainResult({
  /// ARN of the Domain.
  final String? arn,

  /// The date and time the Domain was created.
  final String? createdAt,

  /// Description of the Domain.
  final String? description,

  /// Version of the Domain.
  final String? domainVersion,
  final String? id,

  /// The date and time the Domain was last updated.
  final String? lastUpdatedAt,

  /// The AWS account ID that owns the Domain.
  final String? managedAccountId,
  final String? name,

  /// URL of the Domain.
  final String? portalUrl,
  final String? region,

  /// ID of the root domain unit.
  final String? rootDomainUnitId,

  /// Status of the Domain.
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdAt': ?createdAt,
      'description': ?description,
      'domainVersion': ?domainVersion,
      'id': ?id,
      'lastUpdatedAt': ?lastUpdatedAt,
      'managedAccountId': ?managedAccountId,
      'name': ?name,
      'portalUrl': ?portalUrl,
      'region': ?region,
      'rootDomainUnitId': ?rootDomainUnitId,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      domainVersion: pulumi.decodeOptional(
        map['domainVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      lastUpdatedAt: pulumi.decodeOptional(
        map['lastUpdatedAt'],
        pulumi.decodeString,
      ),
      managedAccountId: pulumi.decodeOptional(
        map['managedAccountId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      portalUrl: pulumi.decodeOptional(map['portalUrl'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      rootDomainUnitId: pulumi.decodeOptional(
        map['rootDomainUnitId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
