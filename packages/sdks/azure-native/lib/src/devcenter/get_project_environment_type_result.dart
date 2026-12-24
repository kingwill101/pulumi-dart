// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity_response.dart';
import 'project_environment_type_update_properties_response_creator_role_assignment.dart';
import 'system_data_response.dart';
import 'user_role_assignment_response.dart';

/// Result data returned by getProjectEnvironmentType.
class const GetProjectEnvironmentTypeResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The role definition assigned to the environment creator on backing resources.
  final ProjectEnvironmentTypeUpdatePropertiesResponseCreatorRoleAssignment?
  creatorRoleAssignment,

  /// Id of a subscription that the environment type will be mapped to. The environment's resources will be deployed into this subscription.
  final String? deploymentTargetId,

  /// The display name of the project environment type.
  final String? displayName,

  /// The number of environments of this type.
  final int? environmentCount,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Managed identity properties
  final ManagedServiceIdentityResponse? identity,

  /// The geo-location for the environment type
  final String? location,

  /// The name of the resource
  final String? name,

  /// The provisioning state of the resource.
  final String? provisioningState,

  /// Defines whether this Environment Type can be used in this Project.
  final String? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Role Assignments created on environment backing resources. This is a mapping from a user object ID to an object of role definition IDs.
  final Map<String, UserRoleAssignmentResponse>? userRoleAssignments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'creatorRoleAssignment': ?creatorRoleAssignment?.toMap(),
      'deploymentTargetId': ?deploymentTargetId,
      'displayName': ?displayName,
      'environmentCount': ?environmentCount,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'userRoleAssignments': ?switch (userRoleAssignments) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            UserRoleAssignmentResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      creatorRoleAssignment: pulumi.decodeNullableObject(
        map['creatorRoleAssignment'],
        ProjectEnvironmentTypeUpdatePropertiesResponseCreatorRoleAssignment
            .fromMap,
      ),
      deploymentTargetId: pulumi.decodeOptional(
        map['deploymentTargetId'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      environmentCount: pulumi.decodeOptional(
        map['environmentCount'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      userRoleAssignments: pulumi.decodeOptional(
        map['userRoleAssignments'],
        (value) =>
            pulumi.decodeObjectMap(value, UserRoleAssignmentResponse.fromMap),
      ),
    );
  }
}
