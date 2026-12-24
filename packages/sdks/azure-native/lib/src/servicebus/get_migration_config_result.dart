// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getMigrationConfig.
class const GetMigrationConfigResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// State in which Standard to Premium Migration is, possible values : Unknown, Reverting, Completing, Initiating, Syncing, Active
  final String? migrationState,

  /// The name of the resource
  final String? name,

  /// Number of entities pending to be replicated.
  final double? pendingReplicationOperationsCount,

  /// Name to access Standard Namespace after migration
  final String? postMigrationName,

  /// Provisioning state of Migration ConfigurationProvisioning state of Migration Configuration
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Existing premium Namespace ARM Id name which has no entities, will be used for migration
  final String? targetNamespace,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'id': ?id,
      'location': ?location,
      'migrationState': ?migrationState,
      'name': ?name,
      'pendingReplicationOperationsCount': ?pendingReplicationOperationsCount,
      'postMigrationName': ?postMigrationName,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'targetNamespace': ?targetNamespace,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      migrationState: pulumi.decodeOptional(
        map['migrationState'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      pendingReplicationOperationsCount: pulumi.decodeOptional(
        map['pendingReplicationOperationsCount'],
        pulumi.decodeNumber,
      ),
      postMigrationName: pulumi.decodeOptional(
        map['postMigrationName'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      targetNamespace: pulumi.decodeOptional(
        map['targetNamespace'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
