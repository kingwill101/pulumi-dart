// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'object_access_control_project_team_response.dart';

/// An access-control entry.
class const ObjectAccessControlResponse({
  /// The name of the bucket.
  required final pulumi.Input<String> bucket,

  /// The domain associated with the entity, if any.
  required final pulumi.Input<String> domain,

  /// The email address associated with the entity, if any.
  required final pulumi.Input<String> email,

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
  required final pulumi.Input<String> entity,

  /// The ID for the entity, if any.
  required final pulumi.Input<String> entityId,

  /// HTTP 1.1 Entity tag for the access-control entry.
  required final pulumi.Input<String> etag,

  /// The content generation of the object, if applied to an object.
  required final pulumi.Input<String> generation,

  /// The kind of item this is. For object access control entries, this is always storage#objectAccessControl.
  required final pulumi.Input<String> kind,

  /// The name of the object, if applied to an object.
  required final pulumi.Input<String> object_,

  /// The project team associated with the entity, if any.
  required final pulumi.Input<ObjectAccessControlProjectTeamResponse>
  projectTeam,

  /// The access permission for the entity.
  required final pulumi.Input<String> role,

  /// The link to this access-control entry.
  required final pulumi.Input<String> selfLink,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'domain': domain,
      'email': email,
      'entity': entity,
      'entityId': entityId,
      'etag': etag,
      'generation': generation,
      'kind': kind,
      'object': object_,
      'projectTeam':
          pulumi.Input.mapInputValue<
            ObjectAccessControlProjectTeamResponse,
            Map<String, dynamic>
          >(projectTeam, (value) => value.toMap()),
      'role': role,
      'selfLink': selfLink,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      domain: pulumi.decodeInput(map['domain'], pulumi.decodeString),
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      entity: pulumi.decodeInput(map['entity'], pulumi.decodeString),
      entityId: pulumi.decodeInput(map['entityId'], pulumi.decodeString),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      generation: pulumi.decodeInput(map['generation'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      object_: pulumi.decodeInput(map['object'], pulumi.decodeString),
      projectTeam: pulumi.decodeObjectInput(
        map['projectTeam'],
        ObjectAccessControlProjectTeamResponse.fromMap,
      ),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
      selfLink: pulumi.decodeInput(map['selfLink'], pulumi.decodeString),
    );
  }
}
