// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint_connection_project_response.dart';

/// Properties of a project.
class const ProjectPropertiesResponse({
  /// Assessment solution ARM id tracked by Microsoft.Migrate/migrateProjects.
  final pulumi.Input<String?>? assessmentSolutionId,

  /// Time when this project was created. Date-Time represented in ISO-8601 format.
  required final pulumi.Input<String> createdTimestamp,

  /// The ARM id of the storage account used for interactions when public access is disabled.
  final pulumi.Input<String?>? customerStorageAccountArmId,

  /// The ARM id of service map workspace created by customer.
  final pulumi.Input<String?>? customerWorkspaceId,

  /// Location of service map workspace created by customer.
  final pulumi.Input<String?>? customerWorkspaceLocation,

  /// Time when last assessment was created. Date-Time represented in ISO-8601 format. This value will be null until assessment is created.
  required final pulumi.Input<String> lastAssessmentTimestamp,

  /// Number of assessments created in the project.
  required final pulumi.Input<int> numberOfAssessments,

  /// Number of groups created in the project.
  required final pulumi.Input<int> numberOfGroups,

  /// Number of machines in the project.
  required final pulumi.Input<int> numberOfMachines,

  /// The list of private endpoint connections to the project.
  required final pulumi.Input<List<PrivateEndpointConnectionProjectResponse>>
  privateEndpointConnections,

  /// Assessment project status.
  final pulumi.Input<String?>? projectStatus,

  /// Provisioning state of the project.
  required final pulumi.Input<String> provisioningState,

  /// This value can be set to 'enabled' to avoid breaking changes on existing customer resources and templates. If set to 'disabled', traffic over public interface is not allowed, and private endpoint connections would be the exclusive access method.
  final pulumi.Input<String?>? publicNetworkAccess,

  /// Endpoint at which the collector agent can call agent REST API.
  required final pulumi.Input<String> serviceEndpoint,

  /// Time when this project was last updated. Date-Time represented in ISO-8601 format.
  required final pulumi.Input<String> updatedTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentSolutionId': ?assessmentSolutionId,
      'createdTimestamp': createdTimestamp,
      'customerStorageAccountArmId': ?customerStorageAccountArmId,
      'customerWorkspaceId': ?customerWorkspaceId,
      'customerWorkspaceLocation': ?customerWorkspaceLocation,
      'lastAssessmentTimestamp': lastAssessmentTimestamp,
      'numberOfAssessments': numberOfAssessments,
      'numberOfGroups': numberOfGroups,
      'numberOfMachines': numberOfMachines,
      'privateEndpointConnections':
          pulumi.Input.mapInputValue<
            List<PrivateEndpointConnectionProjectResponse>,
            List<Map<String, dynamic>>
          >(
            privateEndpointConnections,
            (value) =>
                pulumi.Input.encodeList<
                  PrivateEndpointConnectionProjectResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'projectStatus': ?projectStatus,
      'provisioningState': provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'serviceEndpoint': serviceEndpoint,
      'updatedTimestamp': updatedTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentSolutionId: pulumi.decodeOptionalInput(
        map['assessmentSolutionId'],
        pulumi.decodeString,
      ),
      createdTimestamp: pulumi.decodeInput(
        map['createdTimestamp'],
        pulumi.decodeString,
      ),
      customerStorageAccountArmId: pulumi.decodeOptionalInput(
        map['customerStorageAccountArmId'],
        pulumi.decodeString,
      ),
      customerWorkspaceId: pulumi.decodeOptionalInput(
        map['customerWorkspaceId'],
        pulumi.decodeString,
      ),
      customerWorkspaceLocation: pulumi.decodeOptionalInput(
        map['customerWorkspaceLocation'],
        pulumi.decodeString,
      ),
      lastAssessmentTimestamp: pulumi.decodeInput(
        map['lastAssessmentTimestamp'],
        pulumi.decodeString,
      ),
      numberOfAssessments: pulumi.decodeInput(
        map['numberOfAssessments'],
        pulumi.decodeInt,
      ),
      numberOfGroups: pulumi.decodeInput(
        map['numberOfGroups'],
        pulumi.decodeInt,
      ),
      numberOfMachines: pulumi.decodeInput(
        map['numberOfMachines'],
        pulumi.decodeInt,
      ),
      privateEndpointConnections: pulumi.decodeInput(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionProjectResponse.fromMap,
        ),
      ),
      projectStatus: pulumi.decodeOptionalInput(
        map['projectStatus'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      serviceEndpoint: pulumi.decodeInput(
        map['serviceEndpoint'],
        pulumi.decodeString,
      ),
      updatedTimestamp: pulumi.decodeInput(
        map['updatedTimestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
