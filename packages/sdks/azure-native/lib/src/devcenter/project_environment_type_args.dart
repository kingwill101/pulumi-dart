// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity.dart';
import 'project_environment_type_update_properties_creator_role_assignment.dart';
import 'user_role_assignment.dart';

/// {@template pulumi_devcenter_project_environment_type_args_doc}
/// The set of arguments for ProjectEnvironmentType.
/// {@endtemplate}
/// {@macro pulumi_devcenter_project_environment_type_args_doc}
class const ProjectEnvironmentTypeArgs({
  /// The role definition assigned to the environment creator on backing resources.
  final pulumi.Input<
    ProjectEnvironmentTypeUpdatePropertiesCreatorRoleAssignment?
  >?
  creatorRoleAssignment,

  /// Id of a subscription that the environment type will be mapped to. The environment's resources will be deployed into this subscription.
  final pulumi.Input<String?>? deploymentTargetId,

  /// The display name of the project environment type.
  final pulumi.Input<String?>? displayName,

  /// The name of the environment type.
  final pulumi.Input<String?>? environmentTypeName,

  /// Managed identity properties
  final pulumi.Input<ManagedServiceIdentity?>? identity,

  /// The geo-location for the environment type
  final pulumi.Input<String?>? location,

  /// The name of the project.
  required final pulumi.Input<String> projectName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Defines whether this Environment Type can be used in this Project.
  final pulumi.Input<dynamic>? status,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Role Assignments created on environment backing resources. This is a mapping from a user object ID to an object of role definition IDs.
  final pulumi.Input<Map<String, UserRoleAssignment>?>? userRoleAssignments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'creatorRoleAssignment':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectEnvironmentTypeUpdatePropertiesCreatorRoleAssignment,
            Map<String, dynamic>
          >(creatorRoleAssignment, (value) => value.toMap()),
      'deploymentTargetId': ?deploymentTargetId,
      'displayName': ?displayName,
      'environmentTypeName': ?environmentTypeName,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'projectName': projectName,
      'resourceGroupName': resourceGroupName,
      'status': ?status,
      'tags': ?tags,
      'userRoleAssignments':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, UserRoleAssignment>,
            Map<String, Map<String, dynamic>>
          >(
            userRoleAssignments,
            (value) =>
                pulumi.Input.encodeMapValues<
                  UserRoleAssignment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      creatorRoleAssignment: pulumi.decodeOptionalObjectInput(
        map['creatorRoleAssignment'],
        ProjectEnvironmentTypeUpdatePropertiesCreatorRoleAssignment.fromMap,
      ),
      deploymentTargetId: pulumi.decodeOptionalInput(
        map['deploymentTargetId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      environmentTypeName: pulumi.decodeOptionalInput(
        map['environmentTypeName'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userRoleAssignments: pulumi.decodeOptionalInput(
        map['userRoleAssignments'],
        (value) => pulumi.decodeObjectMap(value, UserRoleAssignment.fromMap),
      ),
    );
  }
}
