// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'db_server_metadata_response.dart';
import 'migration_status_response.dart';
import 'system_data_response.dart';

/// Result data returned by getMigration.
class const GetMigrationResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Indicates if cancel must be triggered for the entire migration.
  final String? cancel,

  /// Current status of a migration.
  final MigrationStatusResponse? currentStatus,

  /// When you want to trigger cancel for specific databases set 'triggerCutover' to 'True' and the names of the specific databases in this array.
  final List<String>? dbsToCancelMigrationOn,

  /// Names of databases to migrate.
  final List<String>? dbsToMigrate,

  /// When you want to trigger cutover for specific databases set 'triggerCutover' to 'True' and the names of the specific databases in this array.
  final List<String>? dbsToTriggerCutoverOn,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// Indicates if roles and permissions must be migrated.
  final String? migrateRoles,

  /// Identifier of a migration.
  final String? migrationId,

  /// Identifier of the private endpoint migration instance.
  final String? migrationInstanceResourceId,

  /// Mode used to perform the migration: Online or Offline.
  final String? migrationMode,

  /// Supported option for a migration.
  final String? migrationOption,

  /// End time (UTC) for migration window.
  final String? migrationWindowEndTimeInUtc,

  /// Start time (UTC) for migration window.
  final String? migrationWindowStartTimeInUtc,

  /// The name of the resource
  final String? name,

  /// Indicates if databases on the target server can be overwritten when already present. If set to 'False', when the migration workflow detects that the database already exists on the target server, it will wait for a confirmation.
  final String? overwriteDbsInTarget,

  /// Indicates whether to setup logical replication on source server, if needed.
  final String? setupLogicalReplicationOnSourceDbIfNeeded,

  /// Fully qualified domain name (FQDN) or IP address of the source server. This property is optional. When provided, the migration service will always use it to connect to the source server.
  final String? sourceDbServerFullyQualifiedDomainName,

  /// Metadata of source database server.
  final DbServerMetadataResponse? sourceDbServerMetadata,

  /// Identifier of the source database server resource, when 'sourceType' is 'PostgreSQLSingleServer'. For other source types this must be set to ipaddress:port@username or hostname:port@username.
  final String? sourceDbServerResourceId,

  /// Source server type used for the migration: ApsaraDB_RDS, AWS, AWS_AURORA, AWS_EC2, AWS_RDS, AzureVM, Crunchy_PostgreSQL, Digital_Ocean_Droplets, Digital_Ocean_PostgreSQL, EDB, EDB_Oracle_Server, EDB_PostgreSQL, GCP, GCP_AlloyDB, GCP_CloudSQL, GCP_Compute, Heroku_PostgreSQL, Huawei_Compute, Huawei_RDS, OnPremises, PostgreSQLCosmosDB, PostgreSQLFlexibleServer, PostgreSQLSingleServer, or Supabase_PostgreSQL
  final String? sourceType,

  /// SSL mode used by a migration. Default SSL mode for 'PostgreSQLSingleServer' is 'VerifyFull'. Default SSL mode for other source types is 'Prefer'.
  final String? sslMode,

  /// Indicates if data migration must start right away.
  final String? startDataMigration,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Fully qualified domain name (FQDN) or IP address of the target server. This property is optional. When provided, the migration service will always use it to connect to the target server.
  final String? targetDbServerFullyQualifiedDomainName,

  /// Metadata of target database server.
  final DbServerMetadataResponse? targetDbServerMetadata,

  /// Identifier of the target database server resource.
  final String? targetDbServerResourceId,

  /// Indicates if cutover must be triggered for the entire migration.
  final String? triggerCutover,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'cancel': ?cancel,
      'currentStatus': ?currentStatus?.toMap(),
      'dbsToCancelMigrationOn': ?dbsToCancelMigrationOn,
      'dbsToMigrate': ?dbsToMigrate,
      'dbsToTriggerCutoverOn': ?dbsToTriggerCutoverOn,
      'id': ?id,
      'location': ?location,
      'migrateRoles': ?migrateRoles,
      'migrationId': ?migrationId,
      'migrationInstanceResourceId': ?migrationInstanceResourceId,
      'migrationMode': ?migrationMode,
      'migrationOption': ?migrationOption,
      'migrationWindowEndTimeInUtc': ?migrationWindowEndTimeInUtc,
      'migrationWindowStartTimeInUtc': ?migrationWindowStartTimeInUtc,
      'name': ?name,
      'overwriteDbsInTarget': ?overwriteDbsInTarget,
      'setupLogicalReplicationOnSourceDbIfNeeded':
          ?setupLogicalReplicationOnSourceDbIfNeeded,
      'sourceDbServerFullyQualifiedDomainName':
          ?sourceDbServerFullyQualifiedDomainName,
      'sourceDbServerMetadata': ?sourceDbServerMetadata?.toMap(),
      'sourceDbServerResourceId': ?sourceDbServerResourceId,
      'sourceType': ?sourceType,
      'sslMode': ?sslMode,
      'startDataMigration': ?startDataMigration,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'targetDbServerFullyQualifiedDomainName':
          ?targetDbServerFullyQualifiedDomainName,
      'targetDbServerMetadata': ?targetDbServerMetadata?.toMap(),
      'targetDbServerResourceId': ?targetDbServerResourceId,
      'triggerCutover': ?triggerCutover,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      cancel: pulumi.decodeOptional(map['cancel'], pulumi.decodeString),
      currentStatus: pulumi.decodeNullableObject(
        map['currentStatus'],
        MigrationStatusResponse.fromMap,
      ),
      dbsToCancelMigrationOn: pulumi.decodeOptional(
        map['dbsToCancelMigrationOn'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dbsToMigrate: pulumi.decodeOptional(
        map['dbsToMigrate'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dbsToTriggerCutoverOn: pulumi.decodeOptional(
        map['dbsToTriggerCutoverOn'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      migrateRoles: pulumi.decodeOptional(
        map['migrateRoles'],
        pulumi.decodeString,
      ),
      migrationId: pulumi.decodeOptional(
        map['migrationId'],
        pulumi.decodeString,
      ),
      migrationInstanceResourceId: pulumi.decodeOptional(
        map['migrationInstanceResourceId'],
        pulumi.decodeString,
      ),
      migrationMode: pulumi.decodeOptional(
        map['migrationMode'],
        pulumi.decodeString,
      ),
      migrationOption: pulumi.decodeOptional(
        map['migrationOption'],
        pulumi.decodeString,
      ),
      migrationWindowEndTimeInUtc: pulumi.decodeOptional(
        map['migrationWindowEndTimeInUtc'],
        pulumi.decodeString,
      ),
      migrationWindowStartTimeInUtc: pulumi.decodeOptional(
        map['migrationWindowStartTimeInUtc'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      overwriteDbsInTarget: pulumi.decodeOptional(
        map['overwriteDbsInTarget'],
        pulumi.decodeString,
      ),
      setupLogicalReplicationOnSourceDbIfNeeded: pulumi.decodeOptional(
        map['setupLogicalReplicationOnSourceDbIfNeeded'],
        pulumi.decodeString,
      ),
      sourceDbServerFullyQualifiedDomainName: pulumi.decodeOptional(
        map['sourceDbServerFullyQualifiedDomainName'],
        pulumi.decodeString,
      ),
      sourceDbServerMetadata: pulumi.decodeNullableObject(
        map['sourceDbServerMetadata'],
        DbServerMetadataResponse.fromMap,
      ),
      sourceDbServerResourceId: pulumi.decodeOptional(
        map['sourceDbServerResourceId'],
        pulumi.decodeString,
      ),
      sourceType: pulumi.decodeOptional(map['sourceType'], pulumi.decodeString),
      sslMode: pulumi.decodeOptional(map['sslMode'], pulumi.decodeString),
      startDataMigration: pulumi.decodeOptional(
        map['startDataMigration'],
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
      targetDbServerFullyQualifiedDomainName: pulumi.decodeOptional(
        map['targetDbServerFullyQualifiedDomainName'],
        pulumi.decodeString,
      ),
      targetDbServerMetadata: pulumi.decodeNullableObject(
        map['targetDbServerMetadata'],
        DbServerMetadataResponse.fromMap,
      ),
      targetDbServerResourceId: pulumi.decodeOptional(
        map['targetDbServerResourceId'],
        pulumi.decodeString,
      ),
      triggerCutover: pulumi.decodeOptional(
        map['triggerCutover'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
