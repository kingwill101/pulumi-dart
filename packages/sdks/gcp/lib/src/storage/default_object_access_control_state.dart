// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'default_object_access_control_project_team.dart';

/// Input properties used for looking up and filtering DefaultObjectAccessControl resources.
class const DefaultObjectAccessControlState({
  /// The name of the bucket.
  final pulumi.Input<String?>? bucket,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The domain associated with the entity.
  final pulumi.Input<String?>? domain,

  /// The email address associated with the entity.
  final pulumi.Input<String?>? email,

  /// The entity holding the permission, in one of the following forms:
  /// * user-{{userId}}
  /// * user-{{email}} (such as "user-liz@example.com")
  /// * group-{{groupId}}
  /// * group-{{email}} (such as "group-example@googlegroups.com")
  /// * domain-{{domain}} (such as "domain-example.com")
  /// * project-team-{{projectId}}
  /// * allUsers
  /// * allAuthenticatedUsers
  final pulumi.Input<String?>? entity,

  /// The ID for the entity
  final pulumi.Input<String?>? entityId,

  /// The content generation of the object, if applied to an object.
  final pulumi.Input<int?>? generation,

  /// The name of the object, if applied to an object.
  final pulumi.Input<String?>? object_,

  /// The project team associated with the entity
  /// Structure is documented below.
  final pulumi.Input<List<DefaultObjectAccessControlProjectTeam>?>?
  projectTeams,

  /// The access permission for the entity.
  /// Possible values are: `OWNER`, `READER`.
  final pulumi.Input<String?>? role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'deletionPolicy': ?deletionPolicy,
      'domain': ?domain,
      'email': ?email,
      'entity': ?entity,
      'entityId': ?entityId,
      'generation': ?generation,
      'object': ?object_,
      'projectTeams':
          ?pulumi.Input.mapOptionalInputValue<
            List<DefaultObjectAccessControlProjectTeam>,
            List<Map<String, dynamic>>
          >(
            projectTeams,
            (value) =>
                pulumi.Input.encodeList<
                  DefaultObjectAccessControlProjectTeam,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'role': ?role,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      email: pulumi.decodeOptionalInput(map['email'], pulumi.decodeString),
      entity: pulumi.decodeOptionalInput(map['entity'], pulumi.decodeString),
      entityId: pulumi.decodeOptionalInput(
        map['entityId'],
        pulumi.decodeString,
      ),
      generation: pulumi.decodeOptionalInput(
        map['generation'],
        pulumi.decodeInt,
      ),
      object_: pulumi.decodeOptionalInput(map['object'], pulumi.decodeString),
      projectTeams: pulumi.decodeOptionalInput(
        map['projectTeams'],
        (value) => pulumi.decodeObjectList(
          value,
          DefaultObjectAccessControlProjectTeam.fromMap,
        ),
      ),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
    );
  }
}
