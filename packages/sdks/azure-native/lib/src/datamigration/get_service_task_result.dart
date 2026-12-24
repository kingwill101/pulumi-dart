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

/// Result data returned by getServiceTask.
class const GetServiceTaskResult({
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
  GetServiceTaskResultPropertiesUnion? get propertiesValue =>
      pulumi.decodeOptional(
        properties,
        GetServiceTaskResultPropertiesUnion.fromValue,
      );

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
sealed class GetServiceTaskResultPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetServiceTaskResultPropertiesUnion item => item,
    ConnectToMongoDbTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsConnectToMongoDbTaskPropertiesResponse(
        item,
      ),
    ConnectToSourceMySqlTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsConnectToSourceMySqlTaskPropertiesResponse(
        item,
      ),
    ConnectToSourceOracleSyncTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsConnectToSourceOracleSyncTaskPropertiesResponse(
        item,
      ),
    ConnectToSourcePostgreSqlSyncTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsConnectToSourcePostgreSqlSyncTaskPropertiesResponse(
        item,
      ),
    ConnectToSourceSqlServerTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsConnectToSourceSqlServerTaskPropertiesResponse(
        item,
      ),
    ConnectToSourceSqlServerSyncTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsConnectToSourceSqlServerSyncTaskPropertiesResponse(
        item,
      ),
    ConnectToTargetAzureDbForMySqlTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsConnectToTargetAzureDbForMySqlTaskPropertiesResponse(
        item,
      ),
    ConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponse(
        item,
      ),
    ConnectToTargetSqlMITaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsConnectToTargetSqlMITaskPropertiesResponse(
        item,
      ),
    ConnectToTargetSqlMISyncTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsConnectToTargetSqlMISyncTaskPropertiesResponse(
        item,
      ),
    ConnectToTargetOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsConnectToTargetOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse(
        item,
      ),
    ConnectToTargetSqlDbTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsConnectToTargetSqlDbTaskPropertiesResponse(
        item,
      ),
    ConnectToTargetSqlSqlDbSyncTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsConnectToTargetSqlSqlDbSyncTaskPropertiesResponse(
        item,
      ),
    GetTdeCertificatesSqlTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsGetTdeCertificatesSqlTaskPropertiesResponse(
        item,
      ),
    GetUserTablesSqlSyncTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsGetUserTablesSqlSyncTaskPropertiesResponse(
        item,
      ),
    GetUserTablesSqlTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsGetUserTablesSqlTaskPropertiesResponse(
        item,
      ),
    GetUserTablesMySqlTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsGetUserTablesMySqlTaskPropertiesResponse(
        item,
      ),
    GetUserTablesOracleTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsGetUserTablesOracleTaskPropertiesResponse(
        item,
      ),
    GetUserTablesPostgreSqlTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsGetUserTablesPostgreSqlTaskPropertiesResponse(
        item,
      ),
    MigrateMongoDbTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsMigrateMongoDbTaskPropertiesResponse(
        item,
      ),
    MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsMigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponse(
        item,
      ),
    MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsMigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponse(
        item,
      ),
    MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsMigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse(
        item,
      ),
    MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsMigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponse(
        item,
      ),
    MigrateSqlServerSqlDbSyncTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsMigrateSqlServerSqlDbSyncTaskPropertiesResponse(
        item,
      ),
    MigrateSqlServerSqlMITaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsMigrateSqlServerSqlMITaskPropertiesResponse(
        item,
      ),
    MigrateSqlServerSqlMISyncTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsMigrateSqlServerSqlMISyncTaskPropertiesResponse(
        item,
      ),
    MigrateSqlServerSqlDbTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsMigrateSqlServerSqlDbTaskPropertiesResponse(
        item,
      ),
    MigrateSsisTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsMigrateSsisTaskPropertiesResponse(
        item,
      ),
    ValidateMongoDbTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsValidateMongoDbTaskPropertiesResponse(
        item,
      ),
    ValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse(
        item,
      ),
    ValidateMigrationInputSqlServerSqlMITaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsValidateMigrationInputSqlServerSqlMITaskPropertiesResponse(
        item,
      ),
    ValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponse(
        item,
      ),
    ValidateMigrationInputSqlServerSqlDbSyncTaskPropertiesResponse item =>
      GetServiceTaskResultPropertiesUnionAsValidateMigrationInputSqlServerSqlDbSyncTaskPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetServiceTaskResultPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetServiceTaskResultPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['taskType']) {
    'Connect.MongoDb' =>
      GetServiceTaskResultPropertiesUnionAsConnectToMongoDbTaskPropertiesResponse(
        ConnectToMongoDbTaskPropertiesResponse.fromMap(map),
      ),
    'ConnectToSource.MySql' =>
      GetServiceTaskResultPropertiesUnionAsConnectToSourceMySqlTaskPropertiesResponse(
        ConnectToSourceMySqlTaskPropertiesResponse.fromMap(map),
      ),
    'ConnectToSource.Oracle.Sync' =>
      GetServiceTaskResultPropertiesUnionAsConnectToSourceOracleSyncTaskPropertiesResponse(
        ConnectToSourceOracleSyncTaskPropertiesResponse.fromMap(map),
      ),
    'ConnectToSource.PostgreSql.Sync' =>
      GetServiceTaskResultPropertiesUnionAsConnectToSourcePostgreSqlSyncTaskPropertiesResponse(
        ConnectToSourcePostgreSqlSyncTaskPropertiesResponse.fromMap(map),
      ),
    'ConnectToSource.SqlServer' =>
      GetServiceTaskResultPropertiesUnionAsConnectToSourceSqlServerTaskPropertiesResponse(
        ConnectToSourceSqlServerTaskPropertiesResponse.fromMap(map),
      ),
    'ConnectToSource.SqlServer.Sync' =>
      GetServiceTaskResultPropertiesUnionAsConnectToSourceSqlServerSyncTaskPropertiesResponse(
        ConnectToSourceSqlServerSyncTaskPropertiesResponse.fromMap(map),
      ),
    'ConnectToTarget.AzureDbForMySql' =>
      GetServiceTaskResultPropertiesUnionAsConnectToTargetAzureDbForMySqlTaskPropertiesResponse(
        ConnectToTargetAzureDbForMySqlTaskPropertiesResponse.fromMap(map),
      ),
    'ConnectToTarget.AzureDbForPostgreSql.Sync' =>
      GetServiceTaskResultPropertiesUnionAsConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponse(
        ConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponse.fromMap(
          map,
        ),
      ),
    'ConnectToTarget.AzureSqlDbMI' =>
      GetServiceTaskResultPropertiesUnionAsConnectToTargetSqlMITaskPropertiesResponse(
        ConnectToTargetSqlMITaskPropertiesResponse.fromMap(map),
      ),
    'ConnectToTarget.AzureSqlDbMI.Sync.LRS' =>
      GetServiceTaskResultPropertiesUnionAsConnectToTargetSqlMISyncTaskPropertiesResponse(
        ConnectToTargetSqlMISyncTaskPropertiesResponse.fromMap(map),
      ),
    'ConnectToTarget.Oracle.AzureDbForPostgreSql.Sync' =>
      GetServiceTaskResultPropertiesUnionAsConnectToTargetOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse(
        ConnectToTargetOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse.fromMap(
          map,
        ),
      ),
    'ConnectToTarget.SqlDb' =>
      GetServiceTaskResultPropertiesUnionAsConnectToTargetSqlDbTaskPropertiesResponse(
        ConnectToTargetSqlDbTaskPropertiesResponse.fromMap(map),
      ),
    'ConnectToTarget.SqlDb.Sync' =>
      GetServiceTaskResultPropertiesUnionAsConnectToTargetSqlSqlDbSyncTaskPropertiesResponse(
        ConnectToTargetSqlSqlDbSyncTaskPropertiesResponse.fromMap(map),
      ),
    'GetTDECertificates.Sql' =>
      GetServiceTaskResultPropertiesUnionAsGetTdeCertificatesSqlTaskPropertiesResponse(
        GetTdeCertificatesSqlTaskPropertiesResponse.fromMap(map),
      ),
    'GetUserTables.AzureSqlDb.Sync' =>
      GetServiceTaskResultPropertiesUnionAsGetUserTablesSqlSyncTaskPropertiesResponse(
        GetUserTablesSqlSyncTaskPropertiesResponse.fromMap(map),
      ),
    'GetUserTables.Sql' =>
      GetServiceTaskResultPropertiesUnionAsGetUserTablesSqlTaskPropertiesResponse(
        GetUserTablesSqlTaskPropertiesResponse.fromMap(map),
      ),
    'GetUserTablesMySql' =>
      GetServiceTaskResultPropertiesUnionAsGetUserTablesMySqlTaskPropertiesResponse(
        GetUserTablesMySqlTaskPropertiesResponse.fromMap(map),
      ),
    'GetUserTablesOracle' =>
      GetServiceTaskResultPropertiesUnionAsGetUserTablesOracleTaskPropertiesResponse(
        GetUserTablesOracleTaskPropertiesResponse.fromMap(map),
      ),
    'GetUserTablesPostgreSql' =>
      GetServiceTaskResultPropertiesUnionAsGetUserTablesPostgreSqlTaskPropertiesResponse(
        GetUserTablesPostgreSqlTaskPropertiesResponse.fromMap(map),
      ),
    'Migrate.MongoDb' =>
      GetServiceTaskResultPropertiesUnionAsMigrateMongoDbTaskPropertiesResponse(
        MigrateMongoDbTaskPropertiesResponse.fromMap(map),
      ),
    'Migrate.MySql.AzureDbForMySql' =>
      GetServiceTaskResultPropertiesUnionAsMigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponse(
        MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponse.fromMap(map),
      ),
    'Migrate.MySql.AzureDbForMySql.Sync' =>
      GetServiceTaskResultPropertiesUnionAsMigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponse(
        MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponse.fromMap(map),
      ),
    'Migrate.Oracle.AzureDbForPostgreSql.Sync' =>
      GetServiceTaskResultPropertiesUnionAsMigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse(
        MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse.fromMap(
          map,
        ),
      ),
    'Migrate.PostgreSql.AzureDbForPostgreSql.SyncV2' =>
      GetServiceTaskResultPropertiesUnionAsMigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponse(
        MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponse.fromMap(
          map,
        ),
      ),
    'Migrate.SqlServer.AzureSqlDb.Sync' =>
      GetServiceTaskResultPropertiesUnionAsMigrateSqlServerSqlDbSyncTaskPropertiesResponse(
        MigrateSqlServerSqlDbSyncTaskPropertiesResponse.fromMap(map),
      ),
    'Migrate.SqlServer.AzureSqlDbMI' =>
      GetServiceTaskResultPropertiesUnionAsMigrateSqlServerSqlMITaskPropertiesResponse(
        MigrateSqlServerSqlMITaskPropertiesResponse.fromMap(map),
      ),
    'Migrate.SqlServer.AzureSqlDbMI.Sync.LRS' =>
      GetServiceTaskResultPropertiesUnionAsMigrateSqlServerSqlMISyncTaskPropertiesResponse(
        MigrateSqlServerSqlMISyncTaskPropertiesResponse.fromMap(map),
      ),
    'Migrate.SqlServer.SqlDb' =>
      GetServiceTaskResultPropertiesUnionAsMigrateSqlServerSqlDbTaskPropertiesResponse(
        MigrateSqlServerSqlDbTaskPropertiesResponse.fromMap(map),
      ),
    'Migrate.Ssis' =>
      GetServiceTaskResultPropertiesUnionAsMigrateSsisTaskPropertiesResponse(
        MigrateSsisTaskPropertiesResponse.fromMap(map),
      ),
    'Validate.MongoDb' =>
      GetServiceTaskResultPropertiesUnionAsValidateMongoDbTaskPropertiesResponse(
        ValidateMongoDbTaskPropertiesResponse.fromMap(map),
      ),
    'Validate.Oracle.AzureDbPostgreSql.Sync' =>
      GetServiceTaskResultPropertiesUnionAsValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse(
        ValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse.fromMap(
          map,
        ),
      ),
    'ValidateMigrationInput.SqlServer.AzureSqlDbMI' =>
      GetServiceTaskResultPropertiesUnionAsValidateMigrationInputSqlServerSqlMITaskPropertiesResponse(
        ValidateMigrationInputSqlServerSqlMITaskPropertiesResponse.fromMap(map),
      ),
    'ValidateMigrationInput.SqlServer.AzureSqlDbMI.Sync.LRS' =>
      GetServiceTaskResultPropertiesUnionAsValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponse(
        ValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponse.fromMap(
          map,
        ),
      ),
    'ValidateMigrationInput.SqlServer.SqlDb.Sync' =>
      GetServiceTaskResultPropertiesUnionAsValidateMigrationInputSqlServerSqlDbSyncTaskPropertiesResponse(
        ValidateMigrationInputSqlServerSqlDbSyncTaskPropertiesResponse.fromMap(
          map,
        ),
      ),
    _ => throw FormatException(
      'Unknown GetServiceTaskResultPropertiesUnion discriminator',
    ),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsConnectToMongoDbTaskPropertiesResponse(
  final ConnectToMongoDbTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Connect.MongoDb',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsConnectToSourceMySqlTaskPropertiesResponse(
  final ConnectToSourceMySqlTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToSource.MySql',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsConnectToSourceOracleSyncTaskPropertiesResponse(
  final ConnectToSourceOracleSyncTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToSource.Oracle.Sync',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsConnectToSourcePostgreSqlSyncTaskPropertiesResponse(
  final ConnectToSourcePostgreSqlSyncTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToSource.PostgreSql.Sync',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsConnectToSourceSqlServerTaskPropertiesResponse(
  final ConnectToSourceSqlServerTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToSource.SqlServer',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsConnectToSourceSqlServerSyncTaskPropertiesResponse(
  final ConnectToSourceSqlServerSyncTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToSource.SqlServer.Sync',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsConnectToTargetAzureDbForMySqlTaskPropertiesResponse(
  final ConnectToTargetAzureDbForMySqlTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToTarget.AzureDbForMySql',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponse(
  final ConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToTarget.AzureDbForPostgreSql.Sync',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsConnectToTargetSqlMITaskPropertiesResponse(
  final ConnectToTargetSqlMITaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToTarget.AzureSqlDbMI',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsConnectToTargetSqlMISyncTaskPropertiesResponse(
  final ConnectToTargetSqlMISyncTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToTarget.AzureSqlDbMI.Sync.LRS',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsConnectToTargetOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse(
  final ConnectToTargetOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse
  value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToTarget.Oracle.AzureDbForPostgreSql.Sync',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsConnectToTargetSqlDbTaskPropertiesResponse(
  final ConnectToTargetSqlDbTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToTarget.SqlDb',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsConnectToTargetSqlSqlDbSyncTaskPropertiesResponse(
  final ConnectToTargetSqlSqlDbSyncTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToTarget.SqlDb.Sync',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsGetTdeCertificatesSqlTaskPropertiesResponse(
  final GetTdeCertificatesSqlTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'GetTDECertificates.Sql',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsGetUserTablesSqlSyncTaskPropertiesResponse(
  final GetUserTablesSqlSyncTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'GetUserTables.AzureSqlDb.Sync',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsGetUserTablesSqlTaskPropertiesResponse(
  final GetUserTablesSqlTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'GetUserTables.Sql',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsGetUserTablesMySqlTaskPropertiesResponse(
  final GetUserTablesMySqlTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'GetUserTablesMySql',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsGetUserTablesOracleTaskPropertiesResponse(
  final GetUserTablesOracleTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'GetUserTablesOracle',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsGetUserTablesPostgreSqlTaskPropertiesResponse(
  final GetUserTablesPostgreSqlTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'GetUserTablesPostgreSql',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsMigrateMongoDbTaskPropertiesResponse(
  final MigrateMongoDbTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.MongoDb',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsMigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponse(
  final MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.MySql.AzureDbForMySql',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsMigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponse(
  final MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.MySql.AzureDbForMySql.Sync',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsMigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse(
  final MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.Oracle.AzureDbForPostgreSql.Sync',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsMigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponse(
  final MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.PostgreSql.AzureDbForPostgreSql.SyncV2',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsMigrateSqlServerSqlDbSyncTaskPropertiesResponse(
  final MigrateSqlServerSqlDbSyncTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.SqlServer.AzureSqlDb.Sync',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsMigrateSqlServerSqlMITaskPropertiesResponse(
  final MigrateSqlServerSqlMITaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.SqlServer.AzureSqlDbMI',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsMigrateSqlServerSqlMISyncTaskPropertiesResponse(
  final MigrateSqlServerSqlMISyncTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.SqlServer.AzureSqlDbMI.Sync.LRS',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsMigrateSqlServerSqlDbTaskPropertiesResponse(
  final MigrateSqlServerSqlDbTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.SqlServer.SqlDb',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsMigrateSsisTaskPropertiesResponse(
  final MigrateSsisTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.Ssis',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsValidateMongoDbTaskPropertiesResponse(
  final ValidateMongoDbTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Validate.MongoDb',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse(
  final ValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Validate.Oracle.AzureDbPostgreSql.Sync',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsValidateMigrationInputSqlServerSqlMITaskPropertiesResponse(
  final ValidateMigrationInputSqlServerSqlMITaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ValidateMigrationInput.SqlServer.AzureSqlDbMI',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponse(
  final ValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ValidateMigrationInput.SqlServer.AzureSqlDbMI.Sync.LRS',
    ...value.toMap(),
  };
}

final class const GetServiceTaskResultPropertiesUnionAsValidateMigrationInputSqlServerSqlDbSyncTaskPropertiesResponse(
  final ValidateMigrationInputSqlServerSqlDbSyncTaskPropertiesResponse value,
) extends GetServiceTaskResultPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ValidateMigrationInput.SqlServer.SqlDb.Sync',
    ...value.toMap(),
  };
}
