// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mongo_connection_information.dart';
import 'mongo_migration_collection.dart';

/// {@template pulumi_datamigration_database_migrations_mongo_to_cosmos_dbv_core_mongo_args_doc}
/// The set of arguments for DatabaseMigrationsMongoToCosmosDbvCoreMongo.
/// {@endtemplate}
/// {@macro pulumi_datamigration_database_migrations_mongo_to_cosmos_dbv_core_mongo_args_doc}
class const DatabaseMigrationsMongoToCosmosDbvCoreMongoArgs({
  /// List of Mongo Collections to be migrated.
  final pulumi.Input<List<MongoMigrationCollection>?>? collectionList,

  /// Expected value is 'MongoToCosmosDbMongo'.
  required final pulumi.Input<String> kind,

  /// Name of the migration.
  final pulumi.Input<String?>? migrationName,

  /// ID for current migration operation.
  final pulumi.Input<String?>? migrationOperationId,

  /// Resource Id of the Migration Service.
  final pulumi.Input<String?>? migrationService,

  /// Error message for migration provisioning failure, if any.
  final pulumi.Input<String?>? provisioningError,

  /// Name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource Id of the target resource.
  final pulumi.Input<String?>? scope,

  /// Source Mongo connection details.
  final pulumi.Input<MongoConnectionInformation?>? sourceMongoConnection,

  /// Target Cosmos DB Mongo connection details.
  final pulumi.Input<MongoConnectionInformation?>? targetMongoConnection,

  /// The name of the target resource/account.
  required final pulumi.Input<String> targetResourceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'collectionList':
          ?pulumi.Input.mapOptionalInputValue<
            List<MongoMigrationCollection>,
            List<Map<String, dynamic>>
          >(
            collectionList,
            (value) =>
                pulumi.Input.encodeList<
                  MongoMigrationCollection,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'kind': kind,
      'migrationName': ?migrationName,
      'migrationOperationId': ?migrationOperationId,
      'migrationService': ?migrationService,
      'provisioningError': ?provisioningError,
      'resourceGroupName': resourceGroupName,
      'scope': ?scope,
      'sourceMongoConnection':
          ?pulumi.Input.mapOptionalInputValue<
            MongoConnectionInformation,
            Map<String, dynamic>
          >(sourceMongoConnection, (value) => value.toMap()),
      'targetMongoConnection':
          ?pulumi.Input.mapOptionalInputValue<
            MongoConnectionInformation,
            Map<String, dynamic>
          >(targetMongoConnection, (value) => value.toMap()),
      'targetResourceName': targetResourceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      collectionList: pulumi.decodeOptionalInput(
        map['collectionList'],
        (value) =>
            pulumi.decodeObjectList(value, MongoMigrationCollection.fromMap),
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      migrationName: pulumi.decodeOptionalInput(
        map['migrationName'],
        pulumi.decodeString,
      ),
      migrationOperationId: pulumi.decodeOptionalInput(
        map['migrationOperationId'],
        pulumi.decodeString,
      ),
      migrationService: pulumi.decodeOptionalInput(
        map['migrationService'],
        pulumi.decodeString,
      ),
      provisioningError: pulumi.decodeOptionalInput(
        map['provisioningError'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      sourceMongoConnection: pulumi.decodeOptionalObjectInput(
        map['sourceMongoConnection'],
        MongoConnectionInformation.fromMap,
      ),
      targetMongoConnection: pulumi.decodeOptionalObjectInput(
        map['targetMongoConnection'],
        MongoConnectionInformation.fromMap,
      ),
      targetResourceName: pulumi.decodeInput(
        map['targetResourceName'],
        pulumi.decodeString,
      ),
    );
  }
}
