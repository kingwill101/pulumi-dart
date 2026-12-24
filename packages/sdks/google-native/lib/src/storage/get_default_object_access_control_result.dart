// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'default_object_access_control_project_team_response.dart';

/// Result data returned by getDefaultObjectAccessControl.
class const GetDefaultObjectAccessControlResult({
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

  /// The content generation of the object, if applied to an object.
  final String? generation,

  /// The kind of item this is. For object access control entries, this is always storage#objectAccessControl.
  final String? kind,

  /// The name of the object, if applied to an object.
  final String? object_,

  /// The project team associated with the entity, if any.
  final DefaultObjectAccessControlProjectTeamResponse? projectTeam,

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
      'generation': ?generation,
      'kind': ?kind,
      'object': ?object_,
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
      generation: pulumi.decodeOptional(map['generation'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      object_: pulumi.decodeOptional(map['object'], pulumi.decodeString),
      projectTeam: pulumi.decodeNullableObject(
        map['projectTeam'],
        DefaultObjectAccessControlProjectTeamResponse.fromMap,
      ),
      role: pulumi.decodeOptional(map['role'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
    );
  }
}
