import 'package:pulumi/pulumi.dart' as pulumi;

import 'connect_to_mongo_db_task_properties_response.dart';
import 'connect_to_source_my_sql_task_properties_response.dart';
import 'connect_to_source_oracle_sync_task_properties_response.dart';
import 'connect_to_source_postgre_sql_sync_task_properties_response.dart';
import 'connect_to_source_sql_server_sync_task_properties_response.dart';
import 'connect_to_source_sql_server_task_properties_response.dart';
import 'connect_to_target_azure_db_for_my_sql_task_properties_response.dart';
import 'connect_to_target_azure_db_for_postgre_sql_sync_task_properties_response.dart';
import 'connect_to_target_oracle_azure_db_for_postgre_sql_sync_task_properties_response.dart';
import 'connect_to_target_sql_db_task_properties_response.dart';
import 'connect_to_target_sql_misync_task_properties_response.dart';
import 'connect_to_target_sql_mitask_properties_response.dart';
import 'connect_to_target_sql_sql_db_sync_task_properties_response.dart';
import 'get_tde_certificates_sql_task_properties_response.dart';
import 'get_user_tables_my_sql_task_properties_response.dart';
import 'get_user_tables_oracle_task_properties_response.dart';
import 'get_user_tables_postgre_sql_task_properties_response.dart';
import 'get_user_tables_sql_sync_task_properties_response.dart';
import 'get_user_tables_sql_task_properties_response.dart';
import 'migrate_mongo_db_task_properties_response.dart';
import 'migrate_my_sql_azure_db_for_my_sql_offline_task_properties_response.dart';
import 'migrate_my_sql_azure_db_for_my_sql_sync_task_properties_response.dart';
import 'migrate_oracle_azure_db_for_postgre_sql_sync_task_properties_response.dart';
import 'migrate_postgre_sql_azure_db_for_postgre_sql_sync_task_properties_response.dart';
import 'migrate_sql_server_sql_db_sync_task_properties_response.dart';
import 'migrate_sql_server_sql_db_task_properties_response.dart';
import 'migrate_sql_server_sql_misync_task_properties_response.dart';
import 'migrate_sql_server_sql_mitask_properties_response.dart';
import 'migrate_ssis_task_properties_response.dart';
import 'system_data_response.dart';
import 'validate_migration_input_sql_server_sql_db_sync_task_properties_response.dart';
import 'validate_migration_input_sql_server_sql_misync_task_properties_response.dart';
import 'validate_migration_input_sql_server_sql_mitask_properties_response.dart';
import 'validate_mongo_db_task_properties_response.dart';
import 'validate_oracle_azure_db_for_postgre_sql_sync_task_properties_response.dart';

/// Result data returned by getTask.
class const GetTaskResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// HTTP strong entity tag value. This is ignored if submitted.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// Resource name.
  final String? name,

  /// Custom task properties
  final dynamic properties,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// Resource type.
  final String? type,
}) {
  /// Typed view of [properties].
  GetTaskResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(properties, GetTaskResultPropertiesUnion.fromValue);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'id': ?id,
      'name': ?name,
      'properties': ?properties,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptional(map['properties'], (value) => value),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'taskType' wire property.
sealed class GetTaskResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetTaskResultPropertiesUnion item => item,
    ConnectToMongoDbTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsConnectToMongoDbTaskPropertiesResponse(
        item,
      ),
    ConnectToSourceMySqlTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsConnectToSourceMySqlTaskPropertiesResponse(
        item,
      ),
    ConnectToSourceOracleSyncTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsConnectToSourceOracleSyncTaskPropertiesResponse(
        item,
      ),
    ConnectToSourcePostgreSqlSyncTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsConnectToSourcePostgreSqlSyncTaskPropertiesResponse(
        item,
      ),
    ConnectToSourceSqlServerTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsConnectToSourceSqlServerTaskPropertiesResponse(
        item,
      ),
    ConnectToSourceSqlServerSyncTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsConnectToSourceSqlServerSyncTaskPropertiesResponse(
        item,
      ),
    ConnectToTargetAzureDbForMySqlTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsConnectToTargetAzureDbForMySqlTaskPropertiesResponse(
        item,
      ),
    ConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponse(
        item,
      ),
    ConnectToTargetSqlMITaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsConnectToTargetSqlMITaskPropertiesResponse(
        item,
      ),
    ConnectToTargetSqlMISyncTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsConnectToTargetSqlMISyncTaskPropertiesResponse(
        item,
      ),
    ConnectToTargetOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsConnectToTargetOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse(
        item,
      ),
    ConnectToTargetSqlDbTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsConnectToTargetSqlDbTaskPropertiesResponse(
        item,
      ),
    ConnectToTargetSqlSqlDbSyncTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsConnectToTargetSqlSqlDbSyncTaskPropertiesResponse(
        item,
      ),
    GetTdeCertificatesSqlTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsGetTdeCertificatesSqlTaskPropertiesResponse(
        item,
      ),
    GetUserTablesSqlSyncTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsGetUserTablesSqlSyncTaskPropertiesResponse(
        item,
      ),
    GetUserTablesSqlTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsGetUserTablesSqlTaskPropertiesResponse(
        item,
      ),
    GetUserTablesMySqlTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsGetUserTablesMySqlTaskPropertiesResponse(
        item,
      ),
    GetUserTablesOracleTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsGetUserTablesOracleTaskPropertiesResponse(
        item,
      ),
    GetUserTablesPostgreSqlTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsGetUserTablesPostgreSqlTaskPropertiesResponse(
        item,
      ),
    MigrateMongoDbTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsMigrateMongoDbTaskPropertiesResponse(item),
    MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsMigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponse(
        item,
      ),
    MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsMigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponse(
        item,
      ),
    MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsMigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse(
        item,
      ),
    MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsMigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponse(
        item,
      ),
    MigrateSqlServerSqlDbSyncTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsMigrateSqlServerSqlDbSyncTaskPropertiesResponse(
        item,
      ),
    MigrateSqlServerSqlMITaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsMigrateSqlServerSqlMITaskPropertiesResponse(
        item,
      ),
    MigrateSqlServerSqlMISyncTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsMigrateSqlServerSqlMISyncTaskPropertiesResponse(
        item,
      ),
    MigrateSqlServerSqlDbTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsMigrateSqlServerSqlDbTaskPropertiesResponse(
        item,
      ),
    MigrateSsisTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsMigrateSsisTaskPropertiesResponse(item),
    ValidateMongoDbTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsValidateMongoDbTaskPropertiesResponse(item),
    ValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse(
        item,
      ),
    ValidateMigrationInputSqlServerSqlMITaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsValidateMigrationInputSqlServerSqlMITaskPropertiesResponse(
        item,
      ),
    ValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponse(
        item,
      ),
    ValidateMigrationInputSqlServerSqlDbSyncTaskPropertiesResponse item =>
      GetTaskResultPropertiesUnionAsValidateMigrationInputSqlServerSqlDbSyncTaskPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(map, GetTaskResultPropertiesUnion.fromMap),
    _ => throw FormatException('Invalid GetTaskResultPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['taskType']) {
    'Connect.MongoDb' =>
      GetTaskResultPropertiesUnionAsConnectToMongoDbTaskPropertiesResponse(
        ConnectToMongoDbTaskPropertiesResponse.fromMap(map),
      ),
    'ConnectToSource.MySql' =>
      GetTaskResultPropertiesUnionAsConnectToSourceMySqlTaskPropertiesResponse(
        ConnectToSourceMySqlTaskPropertiesResponse.fromMap(map),
      ),
    'ConnectToSource.Oracle.Sync' =>
      GetTaskResultPropertiesUnionAsConnectToSourceOracleSyncTaskPropertiesResponse(
        ConnectToSourceOracleSyncTaskPropertiesResponse.fromMap(map),
      ),
    'ConnectToSource.PostgreSql.Sync' =>
      GetTaskResultPropertiesUnionAsConnectToSourcePostgreSqlSyncTaskPropertiesResponse(
        ConnectToSourcePostgreSqlSyncTaskPropertiesResponse.fromMap(map),
      ),
    'ConnectToSource.SqlServer' =>
      GetTaskResultPropertiesUnionAsConnectToSourceSqlServerTaskPropertiesResponse(
        ConnectToSourceSqlServerTaskPropertiesResponse.fromMap(map),
      ),
    'ConnectToSource.SqlServer.Sync' =>
      GetTaskResultPropertiesUnionAsConnectToSourceSqlServerSyncTaskPropertiesResponse(
        ConnectToSourceSqlServerSyncTaskPropertiesResponse.fromMap(map),
      ),
    'ConnectToTarget.AzureDbForMySql' =>
      GetTaskResultPropertiesUnionAsConnectToTargetAzureDbForMySqlTaskPropertiesResponse(
        ConnectToTargetAzureDbForMySqlTaskPropertiesResponse.fromMap(map),
      ),
    'ConnectToTarget.AzureDbForPostgreSql.Sync' =>
      GetTaskResultPropertiesUnionAsConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponse(
        ConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponse.fromMap(
          map,
        ),
      ),
    'ConnectToTarget.AzureSqlDbMI' =>
      GetTaskResultPropertiesUnionAsConnectToTargetSqlMITaskPropertiesResponse(
        ConnectToTargetSqlMITaskPropertiesResponse.fromMap(map),
      ),
    'ConnectToTarget.AzureSqlDbMI.Sync.LRS' =>
      GetTaskResultPropertiesUnionAsConnectToTargetSqlMISyncTaskPropertiesResponse(
        ConnectToTargetSqlMISyncTaskPropertiesResponse.fromMap(map),
      ),
    'ConnectToTarget.Oracle.AzureDbForPostgreSql.Sync' =>
      GetTaskResultPropertiesUnionAsConnectToTargetOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse(
        ConnectToTargetOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse.fromMap(
          map,
        ),
      ),
    'ConnectToTarget.SqlDb' =>
      GetTaskResultPropertiesUnionAsConnectToTargetSqlDbTaskPropertiesResponse(
        ConnectToTargetSqlDbTaskPropertiesResponse.fromMap(map),
      ),
    'ConnectToTarget.SqlDb.Sync' =>
      GetTaskResultPropertiesUnionAsConnectToTargetSqlSqlDbSyncTaskPropertiesResponse(
        ConnectToTargetSqlSqlDbSyncTaskPropertiesResponse.fromMap(map),
      ),
    'GetTDECertificates.Sql' =>
      GetTaskResultPropertiesUnionAsGetTdeCertificatesSqlTaskPropertiesResponse(
        GetTdeCertificatesSqlTaskPropertiesResponse.fromMap(map),
      ),
    'GetUserTables.AzureSqlDb.Sync' =>
      GetTaskResultPropertiesUnionAsGetUserTablesSqlSyncTaskPropertiesResponse(
        GetUserTablesSqlSyncTaskPropertiesResponse.fromMap(map),
      ),
    'GetUserTables.Sql' =>
      GetTaskResultPropertiesUnionAsGetUserTablesSqlTaskPropertiesResponse(
        GetUserTablesSqlTaskPropertiesResponse.fromMap(map),
      ),
    'GetUserTablesMySql' =>
      GetTaskResultPropertiesUnionAsGetUserTablesMySqlTaskPropertiesResponse(
        GetUserTablesMySqlTaskPropertiesResponse.fromMap(map),
      ),
    'GetUserTablesOracle' =>
      GetTaskResultPropertiesUnionAsGetUserTablesOracleTaskPropertiesResponse(
        GetUserTablesOracleTaskPropertiesResponse.fromMap(map),
      ),
    'GetUserTablesPostgreSql' =>
      GetTaskResultPropertiesUnionAsGetUserTablesPostgreSqlTaskPropertiesResponse(
        GetUserTablesPostgreSqlTaskPropertiesResponse.fromMap(map),
      ),
    'Migrate.MongoDb' =>
      GetTaskResultPropertiesUnionAsMigrateMongoDbTaskPropertiesResponse(
        MigrateMongoDbTaskPropertiesResponse.fromMap(map),
      ),
    'Migrate.MySql.AzureDbForMySql' =>
      GetTaskResultPropertiesUnionAsMigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponse(
        MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponse.fromMap(map),
      ),
    'Migrate.MySql.AzureDbForMySql.Sync' =>
      GetTaskResultPropertiesUnionAsMigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponse(
        MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponse.fromMap(map),
      ),
    'Migrate.Oracle.AzureDbForPostgreSql.Sync' =>
      GetTaskResultPropertiesUnionAsMigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse(
        MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse.fromMap(
          map,
        ),
      ),
    'Migrate.PostgreSql.AzureDbForPostgreSql.SyncV2' =>
      GetTaskResultPropertiesUnionAsMigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponse(
        MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponse.fromMap(
          map,
        ),
      ),
    'Migrate.SqlServer.AzureSqlDb.Sync' =>
      GetTaskResultPropertiesUnionAsMigrateSqlServerSqlDbSyncTaskPropertiesResponse(
        MigrateSqlServerSqlDbSyncTaskPropertiesResponse.fromMap(map),
      ),
    'Migrate.SqlServer.AzureSqlDbMI' =>
      GetTaskResultPropertiesUnionAsMigrateSqlServerSqlMITaskPropertiesResponse(
        MigrateSqlServerSqlMITaskPropertiesResponse.fromMap(map),
      ),
    'Migrate.SqlServer.AzureSqlDbMI.Sync.LRS' =>
      GetTaskResultPropertiesUnionAsMigrateSqlServerSqlMISyncTaskPropertiesResponse(
        MigrateSqlServerSqlMISyncTaskPropertiesResponse.fromMap(map),
      ),
    'Migrate.SqlServer.SqlDb' =>
      GetTaskResultPropertiesUnionAsMigrateSqlServerSqlDbTaskPropertiesResponse(
        MigrateSqlServerSqlDbTaskPropertiesResponse.fromMap(map),
      ),
    'Migrate.Ssis' =>
      GetTaskResultPropertiesUnionAsMigrateSsisTaskPropertiesResponse(
        MigrateSsisTaskPropertiesResponse.fromMap(map),
      ),
    'Validate.MongoDb' =>
      GetTaskResultPropertiesUnionAsValidateMongoDbTaskPropertiesResponse(
        ValidateMongoDbTaskPropertiesResponse.fromMap(map),
      ),
    'Validate.Oracle.AzureDbPostgreSql.Sync' =>
      GetTaskResultPropertiesUnionAsValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse(
        ValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse.fromMap(
          map,
        ),
      ),
    'ValidateMigrationInput.SqlServer.AzureSqlDbMI' =>
      GetTaskResultPropertiesUnionAsValidateMigrationInputSqlServerSqlMITaskPropertiesResponse(
        ValidateMigrationInputSqlServerSqlMITaskPropertiesResponse.fromMap(map),
      ),
    'ValidateMigrationInput.SqlServer.AzureSqlDbMI.Sync.LRS' =>
      GetTaskResultPropertiesUnionAsValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponse(
        ValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponse.fromMap(
          map,
        ),
      ),
    'ValidateMigrationInput.SqlServer.SqlDb.Sync' =>
      GetTaskResultPropertiesUnionAsValidateMigrationInputSqlServerSqlDbSyncTaskPropertiesResponse(
        ValidateMigrationInputSqlServerSqlDbSyncTaskPropertiesResponse.fromMap(
          map,
        ),
      ),
    _ => throw FormatException(
      'Unknown GetTaskResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetTaskResultPropertiesUnionAsConnectToMongoDbTaskPropertiesResponse(
  final ConnectToMongoDbTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Connect.MongoDb',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsConnectToSourceMySqlTaskPropertiesResponse(
  final ConnectToSourceMySqlTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToSource.MySql',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsConnectToSourceOracleSyncTaskPropertiesResponse(
  final ConnectToSourceOracleSyncTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToSource.Oracle.Sync',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsConnectToSourcePostgreSqlSyncTaskPropertiesResponse(
  final ConnectToSourcePostgreSqlSyncTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToSource.PostgreSql.Sync',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsConnectToSourceSqlServerTaskPropertiesResponse(
  final ConnectToSourceSqlServerTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToSource.SqlServer',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsConnectToSourceSqlServerSyncTaskPropertiesResponse(
  final ConnectToSourceSqlServerSyncTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToSource.SqlServer.Sync',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsConnectToTargetAzureDbForMySqlTaskPropertiesResponse(
  final ConnectToTargetAzureDbForMySqlTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToTarget.AzureDbForMySql',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponse(
  final ConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToTarget.AzureDbForPostgreSql.Sync',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsConnectToTargetSqlMITaskPropertiesResponse(
  final ConnectToTargetSqlMITaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToTarget.AzureSqlDbMI',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsConnectToTargetSqlMISyncTaskPropertiesResponse(
  final ConnectToTargetSqlMISyncTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToTarget.AzureSqlDbMI.Sync.LRS',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsConnectToTargetOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse(
  final ConnectToTargetOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse
  value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToTarget.Oracle.AzureDbForPostgreSql.Sync',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsConnectToTargetSqlDbTaskPropertiesResponse(
  final ConnectToTargetSqlDbTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToTarget.SqlDb',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsConnectToTargetSqlSqlDbSyncTaskPropertiesResponse(
  final ConnectToTargetSqlSqlDbSyncTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToTarget.SqlDb.Sync',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsGetTdeCertificatesSqlTaskPropertiesResponse(
  final GetTdeCertificatesSqlTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'GetTDECertificates.Sql',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsGetUserTablesSqlSyncTaskPropertiesResponse(
  final GetUserTablesSqlSyncTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'GetUserTables.AzureSqlDb.Sync',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsGetUserTablesSqlTaskPropertiesResponse(
  final GetUserTablesSqlTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'GetUserTables.Sql',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsGetUserTablesMySqlTaskPropertiesResponse(
  final GetUserTablesMySqlTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'GetUserTablesMySql',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsGetUserTablesOracleTaskPropertiesResponse(
  final GetUserTablesOracleTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'GetUserTablesOracle',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsGetUserTablesPostgreSqlTaskPropertiesResponse(
  final GetUserTablesPostgreSqlTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'GetUserTablesPostgreSql',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsMigrateMongoDbTaskPropertiesResponse(
  final MigrateMongoDbTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.MongoDb',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsMigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponse(
  final MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.MySql.AzureDbForMySql',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsMigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponse(
  final MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.MySql.AzureDbForMySql.Sync',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsMigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse(
  final MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.Oracle.AzureDbForPostgreSql.Sync',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsMigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponse(
  final MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.PostgreSql.AzureDbForPostgreSql.SyncV2',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsMigrateSqlServerSqlDbSyncTaskPropertiesResponse(
  final MigrateSqlServerSqlDbSyncTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.SqlServer.AzureSqlDb.Sync',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsMigrateSqlServerSqlMITaskPropertiesResponse(
  final MigrateSqlServerSqlMITaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.SqlServer.AzureSqlDbMI',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsMigrateSqlServerSqlMISyncTaskPropertiesResponse(
  final MigrateSqlServerSqlMISyncTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.SqlServer.AzureSqlDbMI.Sync.LRS',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsMigrateSqlServerSqlDbTaskPropertiesResponse(
  final MigrateSqlServerSqlDbTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.SqlServer.SqlDb',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsMigrateSsisTaskPropertiesResponse(
  final MigrateSsisTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.Ssis',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsValidateMongoDbTaskPropertiesResponse(
  final ValidateMongoDbTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Validate.MongoDb',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse(
  final ValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Validate.Oracle.AzureDbPostgreSql.Sync',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsValidateMigrationInputSqlServerSqlMITaskPropertiesResponse(
  final ValidateMigrationInputSqlServerSqlMITaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ValidateMigrationInput.SqlServer.AzureSqlDbMI',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponse(
  final ValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ValidateMigrationInput.SqlServer.AzureSqlDbMI.Sync.LRS',
    ...value.toMap(),
  };
}

final class const GetTaskResultPropertiesUnionAsValidateMigrationInputSqlServerSqlDbSyncTaskPropertiesResponse(
  final ValidateMigrationInputSqlServerSqlDbSyncTaskPropertiesResponse value,
) extends GetTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ValidateMigrationInput.SqlServer.SqlDb.Sync',
    ...value.toMap(),
  };
}
