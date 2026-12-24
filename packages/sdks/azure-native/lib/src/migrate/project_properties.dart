// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of a project.
class const ProjectProperties({
  /// Assessment solution ARM id tracked by Microsoft.Migrate/migrateProjects.
  final pulumi.Input<String?>? assessmentSolutionId,

  /// The ARM id of the storage account used for interactions when public access is disabled.
  final pulumi.Input<String?>? customerStorageAccountArmId,

  /// The ARM id of service map workspace created by customer.
  final pulumi.Input<String?>? customerWorkspaceId,

  /// Location of service map workspace created by customer.
  final pulumi.Input<String?>? customerWorkspaceLocation,

  /// Assessment project status.
  final pulumi.Input<dynamic>? projectStatus,

  /// This value can be set to 'enabled' to avoid breaking changes on existing customer resources and templates. If set to 'disabled', traffic over public interface is not allowed, and private endpoint connections would be the exclusive access method.
  final pulumi.Input<String?>? publicNetworkAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentSolutionId': ?assessmentSolutionId,
      'customerStorageAccountArmId': ?customerStorageAccountArmId,
      'customerWorkspaceId': ?customerWorkspaceId,
      'customerWorkspaceLocation': ?customerWorkspaceLocation,
      'projectStatus': ?projectStatus,
      'publicNetworkAccess': ?publicNetworkAccess,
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
      projectStatus: pulumi.decodeOptionalInput(
        map['projectStatus'],
        (value) => value,
      ),
      publicNetworkAccess: pulumi.decodeOptionalInput(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
    );
  }
}
