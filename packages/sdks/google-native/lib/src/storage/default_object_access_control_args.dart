// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'default_object_access_control_project_team.dart';

/// {@template pulumi_storage_v1_default_object_access_control_args_doc}
/// The set of arguments for DefaultObjectAccessControl.
/// {@endtemplate}
/// {@macro pulumi_storage_v1_default_object_access_control_args_doc}
class const DefaultObjectAccessControlArgs({
  /// The name of the bucket.
  required final pulumi.Input<String> bucket,

  /// The domain associated with the entity, if any.
  final pulumi.Input<String?>? domain,

  /// The email address associated with the entity, if any.
  final pulumi.Input<String?>? email,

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
  final pulumi.Input<String?>? entity,

  /// The ID for the entity, if any.
  final pulumi.Input<String?>? entityId,

  /// HTTP 1.1 Entity tag for the access-control entry.
  final pulumi.Input<String?>? etag,

  /// The content generation of the object, if applied to an object.
  final pulumi.Input<String?>? generation,

  /// The ID of the access-control entry.
  final pulumi.Input<String?>? id,

  /// The kind of item this is. For object access control entries, this is always storage#objectAccessControl.
  final pulumi.Input<String?>? kind,

  /// The name of the object, if applied to an object.
  final pulumi.Input<String?>? object_,

  /// The project team associated with the entity, if any.
  final pulumi.Input<DefaultObjectAccessControlProjectTeam?>? projectTeam,

  /// The access permission for the entity.
  final pulumi.Input<String?>? role,

  /// The link to this access-control entry.
  final pulumi.Input<String?>? selfLink,

  /// The project to be billed for this request. Required for Requester Pays buckets.
  final pulumi.Input<String?>? userProject,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'domain': ?domain,
      'email': ?email,
      'entity': ?entity,
      'entityId': ?entityId,
      'etag': ?etag,
      'generation': ?generation,
      'id': ?id,
      'kind': ?kind,
      'object': ?object_,
      'projectTeam':
          ?pulumi.Input.mapOptionalInputValue<
            DefaultObjectAccessControlProjectTeam,
            Map<String, dynamic>
          >(projectTeam, (value) => value.toMap()),
      'role': ?role,
      'selfLink': ?selfLink,
      'userProject': ?userProject,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      entity: pulumi.decodeOptionalInput(map['entity'], pulumi.decodeString),
      entityId: pulumi.decodeOptionalInput(
        map['entityId'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      generation: pulumi.decodeOptionalInput(
        map['generation'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      object_: pulumi.decodeOptionalInput(map['object'], pulumi.decodeString),
      projectTeam: pulumi.decodeOptionalObjectInput(
        map['projectTeam'],
        DefaultObjectAccessControlProjectTeam.fromMap,
      ),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      userProject: pulumi.decodeOptionalInput(
        map['userProject'],
        pulumi.decodeString,
      ),
    );
  }
}
