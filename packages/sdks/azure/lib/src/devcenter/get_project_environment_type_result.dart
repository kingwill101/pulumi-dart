// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_project_environment_type_identity.dart';
import 'get_project_environment_type_user_role_assignment.dart';

/// Result data returned by getProjectEnvironmentType.
class const GetProjectEnvironmentTypeResult({
  /// A list of roles assigned to the environment creator.
  final List<String>? creatorRoleAssignmentRoles,

  /// The ID of the subscription that the Environment Type is mapped to.
  final String? deploymentTargetId,
  final String? devCenterProjectId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `identity` block as defined below.
  final List<GetProjectEnvironmentTypeIdentity>? identities,

  /// The Azure Region where the Dev Center Project Environment Type exists.
  final String? location,
  final String? name,

  /// A mapping of tags assigned to the Dev Center Project Environment Type.
  final Map<String, String>? tags,

  /// A `userRoleAssignment` block as defined below.
  final List<GetProjectEnvironmentTypeUserRoleAssignment>? userRoleAssignments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creatorRoleAssignmentRoles': ?creatorRoleAssignmentRoles,
      'deploymentTargetId': ?deploymentTargetId,
      'devCenterProjectId': ?devCenterProjectId,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetProjectEnvironmentTypeIdentity,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'tags': ?tags,
      'userRoleAssignments': ?switch (userRoleAssignments) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetProjectEnvironmentTypeUserRoleAssignment,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creatorRoleAssignmentRoles: pulumi.decodeOptional(
        map['creatorRoleAssignmentRoles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deploymentTargetId: pulumi.decodeOptional(
        map['deploymentTargetId'],
        pulumi.decodeString,
      ),
      devCenterProjectId: pulumi.decodeOptional(
        map['devCenterProjectId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetProjectEnvironmentTypeIdentity.fromMap,
        ),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userRoleAssignments: pulumi.decodeOptional(
        map['userRoleAssignments'],
        (value) => pulumi.decodeObjectList(
          value,
          GetProjectEnvironmentTypeUserRoleAssignment.fromMap,
        ),
      ),
    );
  }
}
