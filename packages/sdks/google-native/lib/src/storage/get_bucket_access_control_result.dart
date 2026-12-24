// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_access_control_project_team_response.dart';

/// Result data returned by getBucketAccessControl.
class const GetBucketAccessControlResult({
  /// The name of the bucket.
  final String? bucket,

  /// The domain associated with the entity, if any.
  final String? domain,

  /// The email address associated with the entity, if any.
  final String? email,

  /// The entity holding the permission, in one of the following forms:
  /// - user-userId
  /// - user-email
  /// - group-groupId
  /// - group-email
  /// - domain-domain
  /// - project-team-projectId
  /// - allUsers
  /// - allAuthenticatedUsers Examples:
  /// - The user liz@example.com would be user-liz@example.com.
  /// - The group example@googlegroups.com would be group-example@googlegroups.com.
  /// - To refer to all members of the Google Apps for Business domain example.com, the entity would be domain-example.com.
  final String? entity,

  /// The ID for the entity, if any.
  final String? entityId,

  /// HTTP 1.1 Entity tag for the access-control entry.
  final String? etag,

  /// The kind of item this is. For bucket access control entries, this is always storage#bucketAccessControl.
  final String? kind,

  /// The project team associated with the entity, if any.
  final BucketAccessControlProjectTeamResponse? projectTeam,

  /// The access permission for the entity.
  final String? role,

  /// The link to this access-control entry.
  final String? selfLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'domain': ?domain,
      'email': ?email,
      'entity': ?entity,
      'entityId': ?entityId,
      'etag': ?etag,
      'kind': ?kind,
      'projectTeam': ?projectTeam?.toMap(),
      'role': ?role,
      'selfLink': ?selfLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptional(map['bucket'], pulumi.decodeString),
      domain: pulumi.decodeOptional(map['domain'], pulumi.decodeString),
      email: pulumi.decodeOptional(map['email'], pulumi.decodeString),
      entity: pulumi.decodeOptional(map['entity'], pulumi.decodeString),
      entityId: pulumi.decodeOptional(map['entityId'], pulumi.decodeString),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      projectTeam: pulumi.decodeNullableObject(
        map['projectTeam'],
        BucketAccessControlProjectTeamResponse.fromMap,
      ),
      role: pulumi.decodeOptional(map['role'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
    );
  }
}
