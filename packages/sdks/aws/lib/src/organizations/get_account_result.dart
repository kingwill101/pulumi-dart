// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAccount.
class const GetAccountResult({
  final String? accountId,

  /// ARN of the organization.
  final String? arn,

  /// Email address of the owner assigned to the new member account.
  final String? email,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Method by which the account joined the organization.
  final String? joinedMethod,

  /// Date the account became a part of the organization.
  final String? joinedTimestamp,

  /// Friendly name for the member account.
  final String? name,

  /// Parent Organizational Unit ID or Root ID for the account.
  final String? parentId,

  /// State of the account in the organization.
  final String? state,

  /// Map of tags for the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'arn': ?arn,
      'email': ?email,
      'id': ?id,
      'joinedMethod': ?joinedMethod,
      'joinedTimestamp': ?joinedTimestamp,
      'name': ?name,
      'parentId': ?parentId,
      'state': ?state,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      email: pulumi.decodeOptional(map['email'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      joinedMethod: pulumi.decodeOptional(
        map['joinedMethod'],
        pulumi.decodeString,
      ),
      joinedTimestamp: pulumi.decodeOptional(
        map['joinedTimestamp'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parentId: pulumi.decodeOptional(map['parentId'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
