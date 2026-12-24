// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migration_secret_parameters.dart';

/// {@template pulumi_dbforpostgresql_migration_args_doc}
/// The set of arguments for Migration.
/// {@endtemplate}
/// {@macro pulumi_dbforpostgresql_migration_args_doc}
class const MigrationArgs({
  /// Indicates if cancel must be triggered for the entire migration.
  final pulumi.Input<dynamic>? cancel,

  /// When you want to trigger cancel for specific databases set 'triggerCutover' to 'True' and the names of the specific databases in this array.
  final pulumi.Input<List<String>?>? dbsToCancelMigrationOn,

  /// Names of databases to migrate.
  final pulumi.Input<List<String>?>? dbsToMigrate,

  /// When you want to trigger cutover for specific databases set 'triggerCutover' to 'True' and the names of the specific databases in this array.
  final pulumi.Input<List<String>?>? dbsToTriggerCutoverOn,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// Indicates if roles and permissions must be migrated.
  final pulumi.Input<dynamic>? migrateRoles,

  /// Identifier of the private endpoint migration instance.
  final pulumi.Input<String?>? migrationInstanceResourceId,

  /// Mode used to perform the migration: Online or Offline.
  final pulumi.Input<dynamic>? migrationMode,

  /// Name of migration.
  final pulumi.Input<String?>? migrationName,

  /// Supported option for a migration.
  final pulumi.Input<dynamic>? migrationOption,

  /// End time (UTC) for migration window.
  final pulumi.Input<String?>? migrationWindowEndTimeInUtc,

  /// Start time (UTC) for migration window.
  final pulumi.Input<String?>? migrationWindowStartTimeInUtc,

  /// Indicates if databases on the target server can be overwritten when already present. If set to 'False', when the migration workflow detects that the database already exists on the target server, it will wait for a confirmation.
  final pulumi.Input<dynamic>? overwriteDbsInTarget,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Migration secret parameters.
  final pulumi.Input<MigrationSecretParameters?>? secretParameters,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// Indicates whether to setup logical replication on source server, if needed.
  final pulumi.Input<dynamic>? setupLogicalReplicationOnSourceDbIfNeeded,

  /// Fully qualified domain name (FQDN) or IP address of the source server. This property is optional. When provided, the migration service will always use it to connect to the source server.
  final pulumi.Input<String?>? sourceDbServerFullyQualifiedDomainName,

  /// Identifier of the source database server resource, when 'sourceType' is 'PostgreSQLSingleServer'. For other source types this must be set to ipaddress:port@username or hostname:port@username.
  final pulumi.Input<String?>? sourceDbServerResourceId,

  /// Source server type used for the migration: ApsaraDB_RDS, AWS, AWS_AURORA, AWS_EC2, AWS_RDS, AzureVM, Crunchy_PostgreSQL, Digital_Ocean_Droplets, Digital_Ocean_PostgreSQL, EDB, EDB_Oracle_Server, EDB_PostgreSQL, GCP, GCP_AlloyDB, GCP_CloudSQL, GCP_Compute, Heroku_PostgreSQL, Huawei_Compute, Huawei_RDS, OnPremises, PostgreSQLCosmosDB, PostgreSQLFlexibleServer, PostgreSQLSingleServer, or Supabase_PostgreSQL
  final pulumi.Input<dynamic>? sourceType,

  /// SSL mode used by a migration. Default SSL mode for 'PostgreSQLSingleServer' is 'VerifyFull'. Default SSL mode for other source types is 'Prefer'.
  final pulumi.Input<dynamic>? sslMode,

  /// Indicates if data migration must start right away.
  final pulumi.Input<dynamic>? startDataMigration,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Fully qualified domain name (FQDN) or IP address of the target server. This property is optional. When provided, the migration service will always use it to connect to the target server.
  final pulumi.Input<String?>? targetDbServerFullyQualifiedDomainName,

  /// Indicates if cutover must be triggered for the entire migration.
  final pulumi.Input<dynamic>? triggerCutover,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cancel': ?cancel,
      'dbsToCancelMigrationOn': ?dbsToCancelMigrationOn,
      'dbsToMigrate': ?dbsToMigrate,
      'dbsToTriggerCutoverOn': ?dbsToTriggerCutoverOn,
      'location': ?location,
      'migrateRoles': ?migrateRoles,
      'migrationInstanceResourceId': ?migrationInstanceResourceId,
      'migrationMode': ?migrationMode,
      'migrationName': ?migrationName,
      'migrationOption': ?migrationOption,
      'migrationWindowEndTimeInUtc': ?migrationWindowEndTimeInUtc,
      'migrationWindowStartTimeInUtc': ?migrationWindowStartTimeInUtc,
      'overwriteDbsInTarget': ?overwriteDbsInTarget,
      'resourceGroupName': resourceGroupName,
      'secretParameters':
          ?pulumi.Input.mapOptionalInputValue<
            MigrationSecretParameters,
            Map<String, dynamic>
          >(secretParameters, (value) => value.toMap()),
      'serverName': serverName,
      'setupLogicalReplicationOnSourceDbIfNeeded':
          ?setupLogicalReplicationOnSourceDbIfNeeded,
      'sourceDbServerFullyQualifiedDomainName':
          ?sourceDbServerFullyQualifiedDomainName,
      'sourceDbServerResourceId': ?sourceDbServerResourceId,
      'sourceType': ?sourceType,
      'sslMode': ?sslMode,
      'startDataMigration': ?startDataMigration,
      'tags': ?tags,
      'targetDbServerFullyQualifiedDomainName':
          ?targetDbServerFullyQualifiedDomainName,
      'triggerCutover': ?triggerCutover,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cancel: pulumi.decodeOptionalInput(map['cancel'], (value) => value),
      dbsToCancelMigrationOn: pulumi.decodeOptionalInput(
        map['dbsToCancelMigrationOn'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dbsToMigrate: pulumi.decodeOptionalInput(
        map['dbsToMigrate'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dbsToTriggerCutoverOn: pulumi.decodeOptionalInput(
        map['dbsToTriggerCutoverOn'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      migrateRoles: pulumi.decodeOptionalInput(
        map['migrateRoles'],
        (value) => value,
      ),
      migrationInstanceResourceId: pulumi.decodeOptionalInput(
        map['migrationInstanceResourceId'],
        pulumi.decodeString,
      ),
      migrationMode: pulumi.decodeOptionalInput(
        map['migrationMode'],
        (value) => value,
      ),
      migrationName: pulumi.decodeOptionalInput(
        map['migrationName'],
        pulumi.decodeString,
      ),
      migrationOption: pulumi.decodeOptionalInput(
        map['migrationOption'],
        (value) => value,
      ),
      migrationWindowEndTimeInUtc: pulumi.decodeOptionalInput(
        map['migrationWindowEndTimeInUtc'],
        pulumi.decodeString,
      ),
      migrationWindowStartTimeInUtc: pulumi.decodeOptionalInput(
        map['migrationWindowStartTimeInUtc'],
        pulumi.decodeString,
      ),
      overwriteDbsInTarget: pulumi.decodeOptionalInput(
        map['overwriteDbsInTarget'],
        (value) => value,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secretParameters: pulumi.decodeOptionalObjectInput(
        map['secretParameters'],
        MigrationSecretParameters.fromMap,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      setupLogicalReplicationOnSourceDbIfNeeded: pulumi.decodeOptionalInput(
        map['setupLogicalReplicationOnSourceDbIfNeeded'],
        (value) => value,
      ),
      sourceDbServerFullyQualifiedDomainName: pulumi.decodeOptionalInput(
        map['sourceDbServerFullyQualifiedDomainName'],
        pulumi.decodeString,
      ),
      sourceDbServerResourceId: pulumi.decodeOptionalInput(
        map['sourceDbServerResourceId'],
        pulumi.decodeString,
      ),
      sourceType: pulumi.decodeOptionalInput(
        map['sourceType'],
        (value) => value,
      ),
      sslMode: pulumi.decodeOptionalInput(map['sslMode'], (value) => value),
      startDataMigration: pulumi.decodeOptionalInput(
        map['startDataMigration'],
        (value) => value,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetDbServerFullyQualifiedDomainName: pulumi.decodeOptionalInput(
        map['targetDbServerFullyQualifiedDomainName'],
        pulumi.decodeString,
      ),
      triggerCutover: pulumi.decodeOptionalInput(
        map['triggerCutover'],
        (value) => value,
      ),
    );
  }
}
