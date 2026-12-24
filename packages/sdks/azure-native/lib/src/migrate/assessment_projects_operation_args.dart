// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_migrate_assessment_projects_operation_args_doc}
/// The set of arguments for AssessmentProjectsOperation.
/// {@endtemplate}
/// {@macro pulumi_migrate_assessment_projects_operation_args_doc}
class const AssessmentProjectsOperationArgs({
  /// Assessment solution ARM id tracked by Microsoft.Migrate/migrateProjects.
  final pulumi.Input<String?>? assessmentSolutionId,

  /// The ARM id of the storage account used for interactions when public access is
  /// disabled.
  final pulumi.Input<String?>? customerStorageAccountArmId,

  /// The ARM id of service map workspace created by customer.
  final pulumi.Input<String?>? customerWorkspaceId,

  /// Location of service map workspace created by customer.
  final pulumi.Input<String?>? customerWorkspaceLocation,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Assessment Project Name
  final pulumi.Input<String?>? projectName,

  /// Assessment project status.
  final pulumi.Input<dynamic>? projectStatus,

  /// The status of the last operation.
  final pulumi.Input<dynamic>? provisioningState,

  /// This value can be set to 'enabled' to avoid breaking changes on existing
  /// customer resources and templates. If set to 'disabled', traffic over public
  /// interface is not allowed, and private endpoint connections would be the
  /// exclusive access method.
  final pulumi.Input<String?>? publicNetworkAccess,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentSolutionId': ?assessmentSolutionId,
      'customerStorageAccountArmId': ?customerStorageAccountArmId,
      'customerWorkspaceId': ?customerWorkspaceId,
      'customerWorkspaceLocation': ?customerWorkspaceLocation,
      'location': ?location,
      'projectName': ?projectName,
      'projectStatus': ?projectStatus,
      'provisioningState': ?provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentSolutionId: pulumi.decodeOptionalInput(
        map['assessmentSolutionId'],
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
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeOptionalInput(
        map['projectName'],
        pulumi.decodeString,
      ),
      projectStatus: pulumi.decodeOptionalInput(
        map['projectStatus'],
        (value) => value,
      ),
      provisioningState: pulumi.decodeOptionalInput(
        map['provisioningState'],
        (value) => value,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
