// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_environment_type_identity.dart';
import 'project_environment_type_user_role_assignment.dart';

/// {@template pulumi_devcenter_project_environment_type_project_environment_type_args_doc}
/// The set of arguments for ProjectEnvironmentType.
/// {@endtemplate}
/// {@macro pulumi_devcenter_project_environment_type_project_environment_type_args_doc}
class const ProjectEnvironmentTypeArgs({
  /// A list of roles to assign to the environment creator.
  final pulumi.Input<List<String>?>? creatorRoleAssignmentRoles,

  /// The ID of the subscription that the Environment Type will be mapped to. The environment's resources will be deployed into this subscription.
  required final pulumi.Input<String> deploymentTargetId,

  /// The ID of the associated Dev Center Project. Changing this forces a new resource to be created.
  required final pulumi.Input<String> devCenterProjectId,

  /// An `identity` block as defined below.
  required final pulumi.Input<ProjectEnvironmentTypeIdentity> identity,

  /// The Azure Region where the Dev Center Project Environment Type should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name of this Dev Center Project Environment Type. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// A mapping of tags which should be assigned to the Dev Center Project Environment Type.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A `userRoleAssignment` block as defined below.
  final pulumi.Input<List<ProjectEnvironmentTypeUserRoleAssignment>?>?
  userRoleAssignments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creatorRoleAssignmentRoles': ?creatorRoleAssignmentRoles,
      'deploymentTargetId': deploymentTargetId,
      'devCenterProjectId': devCenterProjectId,
      'identity':
          pulumi.Input.mapInputValue<
            ProjectEnvironmentTypeIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'tags': ?tags,
      'userRoleAssignments':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProjectEnvironmentTypeUserRoleAssignment>,
            List<Map<String, dynamic>>
          >(
            userRoleAssignments,
            (value) =>
                pulumi.Input.encodeList<
                  ProjectEnvironmentTypeUserRoleAssignment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creatorRoleAssignmentRoles: pulumi.decodeOptionalInput(
        map['creatorRoleAssignmentRoles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deploymentTargetId: pulumi.decodeInput(
        map['deploymentTargetId'],
        pulumi.decodeString,
      ),
      devCenterProjectId: pulumi.decodeInput(
        map['devCenterProjectId'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeObjectInput(
        map['identity'],
        ProjectEnvironmentTypeIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userRoleAssignments: pulumi.decodeOptionalInput(
        map['userRoleAssignments'],
        (value) => pulumi.decodeObjectList(
          value,
          ProjectEnvironmentTypeUserRoleAssignment.fromMap,
        ),
      ),
    );
  }
}
