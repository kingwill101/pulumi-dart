// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'private_endpoint_connection_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAssessmentProjectsOperation.
class const GetAssessmentProjectsOperationResult({
  /// Assessment solution ARM id tracked by Microsoft.Migrate/migrateProjects.
  final String? assessmentSolutionId,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Time when this project was created. Date-Time represented in ISO-8601 format.
  final String? createdTimestamp,

  /// The ARM id of the storage account used for interactions when public access is
  /// disabled.
  final String? customerStorageAccountArmId,

  /// The ARM id of service map workspace created by customer.
  final String? customerWorkspaceId,

  /// Location of service map workspace created by customer.
  final String? customerWorkspaceLocation,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// The list of private endpoint connections to the project.
  final List<PrivateEndpointConnectionResponse>? privateEndpointConnections,

  /// Assessment project status.
  final String? projectStatus,

  /// The status of the last operation.
  final String? provisioningState,

  /// This value can be set to 'enabled' to avoid breaking changes on existing
  /// customer resources and templates. If set to 'disabled', traffic over public
  /// interface is not allowed, and private endpoint connections would be the
  /// exclusive access method.
  final String? publicNetworkAccess,

  /// Endpoint at which the collector agent can call agent REST API.
  final String? serviceEndpoint,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Time when this project was last updated. Date-Time represented in ISO-8601
  /// format.
  final String? updatedTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentSolutionId': ?assessmentSolutionId,
      'azureApiVersion': ?azureApiVersion,
      'createdTimestamp': ?createdTimestamp,
      'customerStorageAccountArmId': ?customerStorageAccountArmId,
      'customerWorkspaceId': ?customerWorkspaceId,
      'customerWorkspaceLocation': ?customerWorkspaceLocation,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PrivateEndpointConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'projectStatus': ?projectStatus,
      'provisioningState': ?provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'serviceEndpoint': ?serviceEndpoint,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'updatedTimestamp': ?updatedTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentSolutionId: pulumi.decodeOptional(
        map['assessmentSolutionId'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createdTimestamp: pulumi.decodeOptional(
        map['createdTimestamp'],
        pulumi.decodeString,
      ),
      customerStorageAccountArmId: pulumi.decodeOptional(
        map['customerStorageAccountArmId'],
        pulumi.decodeString,
      ),
      customerWorkspaceId: pulumi.decodeOptional(
        map['customerWorkspaceId'],
        pulumi.decodeString,
      ),
      customerWorkspaceLocation: pulumi.decodeOptional(
        map['customerWorkspaceLocation'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      projectStatus: pulumi.decodeOptional(
        map['projectStatus'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      serviceEndpoint: pulumi.decodeOptional(
        map['serviceEndpoint'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedTimestamp: pulumi.decodeOptional(
        map['updatedTimestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
