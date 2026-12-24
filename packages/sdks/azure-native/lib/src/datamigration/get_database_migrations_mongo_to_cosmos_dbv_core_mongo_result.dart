// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_info_response.dart';
import 'mongo_connection_information_response.dart';
import 'mongo_migration_collection_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDatabaseMigrationsMongoToCosmosDbvCoreMongo.
class const GetDatabaseMigrationsMongoToCosmosDbvCoreMongoResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// List of Mongo Collections to be migrated.
  final List<MongoMigrationCollectionResponse>? collectionList,

  /// Database migration end time.
  final String? endedOn,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Expected value is 'MongoToCosmosDbMongo'.
  final String? kind,

  /// Error details in case of migration failure.
  final ErrorInfoResponse? migrationFailureError,

  /// ID for current migration operation.
  final String? migrationOperationId,

  /// Resource Id of the Migration Service.
  final String? migrationService,

  /// Migration status.
  final String? migrationStatus,

  /// The name of the resource
  final String? name,

  /// Error message for migration provisioning failure, if any.
  final String? provisioningError,

  /// Provisioning State of migration. ProvisioningState as Succeeded implies that validations have been performed and migration has started.
  final String? provisioningState,

  /// Resource Id of the target resource.
  final String? scope,

  /// Source Mongo connection details.
  final MongoConnectionInformationResponse? sourceMongoConnection,

  /// Database migration start time.
  final String? startedOn,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Target Cosmos DB Mongo connection details.
  final MongoConnectionInformationResponse? targetMongoConnection,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'collectionList': ?switch (collectionList) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            MongoMigrationCollectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'endedOn': ?endedOn,
      'id': ?id,
      'kind': ?kind,
      'migrationFailureError': ?migrationFailureError?.toMap(),
      'migrationOperationId': ?migrationOperationId,
      'migrationService': ?migrationService,
      'migrationStatus': ?migrationStatus,
      'name': ?name,
      'provisioningError': ?provisioningError,
      'provisioningState': ?provisioningState,
      'scope': ?scope,
      'sourceMongoConnection': ?sourceMongoConnection?.toMap(),
      'startedOn': ?startedOn,
      'systemData': ?systemData?.toMap(),
      'targetMongoConnection': ?targetMongoConnection?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      collectionList: pulumi.decodeOptional(
        map['collectionList'],
        (value) => pulumi.decodeObjectList(
          value,
          MongoMigrationCollectionResponse.fromMap,
        ),
      ),
      endedOn: pulumi.decodeOptional(map['endedOn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      migrationFailureError: pulumi.decodeNullableObject(
        map['migrationFailureError'],
        ErrorInfoResponse.fromMap,
      ),
      migrationOperationId: pulumi.decodeOptional(
        map['migrationOperationId'],
        pulumi.decodeString,
      ),
      migrationService: pulumi.decodeOptional(
        map['migrationService'],
        pulumi.decodeString,
      ),
      migrationStatus: pulumi.decodeOptional(
        map['migrationStatus'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningError: pulumi.decodeOptional(
        map['provisioningError'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
      sourceMongoConnection: pulumi.decodeNullableObject(
        map['sourceMongoConnection'],
        MongoConnectionInformationResponse.fromMap,
      ),
      startedOn: pulumi.decodeOptional(map['startedOn'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      targetMongoConnection: pulumi.decodeNullableObject(
        map['targetMongoConnection'],
        MongoConnectionInformationResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
