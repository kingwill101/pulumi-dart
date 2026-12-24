import 'package:pulumi/pulumi.dart' as pulumi;

import 'connect_to_mongo_db_task_properties.dart';
import 'connect_to_source_my_sql_task_properties.dart';
import 'connect_to_source_oracle_sync_task_properties.dart';
import 'connect_to_source_postgre_sql_sync_task_properties.dart';
import 'connect_to_source_sql_server_sync_task_properties.dart';
import 'connect_to_source_sql_server_task_properties.dart';
import 'connect_to_target_azure_db_for_my_sql_task_properties.dart';
import 'connect_to_target_azure_db_for_postgre_sql_sync_task_properties.dart';
import 'connect_to_target_oracle_azure_db_for_postgre_sql_sync_task_properties.dart';
import 'connect_to_target_sql_db_task_properties.dart';
import 'connect_to_target_sql_misync_task_properties.dart';
import 'connect_to_target_sql_mitask_properties.dart';
import 'connect_to_target_sql_sql_db_sync_task_properties.dart';
import 'get_tde_certificates_sql_task_properties.dart';
import 'get_user_tables_my_sql_task_properties.dart';
import 'get_user_tables_oracle_task_properties.dart';
import 'get_user_tables_postgre_sql_task_properties.dart';
import 'get_user_tables_sql_sync_task_properties.dart';
import 'get_user_tables_sql_task_properties.dart';
import 'migrate_mongo_db_task_properties.dart';
import 'migrate_my_sql_azure_db_for_my_sql_offline_task_properties.dart';
import 'migrate_my_sql_azure_db_for_my_sql_sync_task_properties.dart';
import 'migrate_oracle_azure_db_for_postgre_sql_sync_task_properties.dart';
import 'migrate_postgre_sql_azure_db_for_postgre_sql_sync_task_properties.dart';
import 'migrate_sql_server_sql_db_sync_task_properties.dart';
import 'migrate_sql_server_sql_db_task_properties.dart';
import 'migrate_sql_server_sql_misync_task_properties.dart';
import 'migrate_sql_server_sql_mitask_properties.dart';
import 'migrate_ssis_task_properties.dart';
import 'validate_migration_input_sql_server_sql_db_sync_task_properties.dart';
import 'validate_migration_input_sql_server_sql_misync_task_properties.dart';
import 'validate_migration_input_sql_server_sql_mitask_properties.dart';
import 'validate_mongo_db_task_properties.dart';
import 'validate_oracle_azure_db_for_postgre_sql_sync_task_properties.dart';

/// {@template pulumi_datamigration_service_task_args_doc}
/// The set of arguments for ServiceTask.
/// {@endtemplate}
/// {@macro pulumi_datamigration_service_task_args_doc}
class const ServiceTaskArgs({
  /// Name of the resource group
  required final pulumi.Input<String> groupName,

  /// Custom task properties
  final pulumi.Input<dynamic>? properties,

  /// Name of the service
  required final pulumi.Input<String> serviceName,

  /// Name of the Task
  final pulumi.Input<String?>? taskName,
}) {
  /// Typed view of [properties].
  pulumi.Output<ServiceTaskArgsPropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input => pulumi.decodeUnionInput<ServiceTaskArgsPropertiesUnion?>(
          input,
          (value) => value == null
              ? null
              : ServiceTaskArgsPropertiesUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupName': groupName,
      'properties': ?properties,
      'serviceName': serviceName,
      'taskName': ?taskName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => value,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      taskName: pulumi.decodeOptionalInput(
        map['taskName'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'taskType' wire property.
sealed class ServiceTaskArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ServiceTaskArgsPropertiesUnion item => item,
    ConnectToMongoDbTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsConnectToMongoDbTaskProperties(item),
    ConnectToSourceMySqlTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsConnectToSourceMySqlTaskProperties(item),
    ConnectToSourceOracleSyncTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsConnectToSourceOracleSyncTaskProperties(
        item,
      ),
    ConnectToSourcePostgreSqlSyncTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsConnectToSourcePostgreSqlSyncTaskProperties(
        item,
      ),
    ConnectToSourceSqlServerTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsConnectToSourceSqlServerTaskProperties(
        item,
      ),
    ConnectToSourceSqlServerSyncTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsConnectToSourceSqlServerSyncTaskProperties(
        item,
      ),
    ConnectToTargetAzureDbForMySqlTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsConnectToTargetAzureDbForMySqlTaskProperties(
        item,
      ),
    ConnectToTargetAzureDbForPostgreSqlSyncTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsConnectToTargetAzureDbForPostgreSqlSyncTaskProperties(
        item,
      ),
    ConnectToTargetSqlMITaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsConnectToTargetSqlMITaskProperties(item),
    ConnectToTargetSqlMISyncTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsConnectToTargetSqlMISyncTaskProperties(
        item,
      ),
    ConnectToTargetOracleAzureDbForPostgreSqlSyncTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsConnectToTargetOracleAzureDbForPostgreSqlSyncTaskProperties(
        item,
      ),
    ConnectToTargetSqlDbTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsConnectToTargetSqlDbTaskProperties(item),
    ConnectToTargetSqlSqlDbSyncTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsConnectToTargetSqlSqlDbSyncTaskProperties(
        item,
      ),
    GetTdeCertificatesSqlTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsGetTdeCertificatesSqlTaskProperties(item),
    GetUserTablesSqlSyncTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsGetUserTablesSqlSyncTaskProperties(item),
    GetUserTablesSqlTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsGetUserTablesSqlTaskProperties(item),
    GetUserTablesMySqlTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsGetUserTablesMySqlTaskProperties(item),
    GetUserTablesOracleTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsGetUserTablesOracleTaskProperties(item),
    GetUserTablesPostgreSqlTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsGetUserTablesPostgreSqlTaskProperties(
        item,
      ),
    MigrateMongoDbTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsMigrateMongoDbTaskProperties(item),
    MigrateMySqlAzureDbForMySqlOfflineTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsMigrateMySqlAzureDbForMySqlOfflineTaskProperties(
        item,
      ),
    MigrateMySqlAzureDbForMySqlSyncTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsMigrateMySqlAzureDbForMySqlSyncTaskProperties(
        item,
      ),
    MigrateOracleAzureDbForPostgreSqlSyncTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsMigrateOracleAzureDbForPostgreSqlSyncTaskProperties(
        item,
      ),
    MigratePostgreSqlAzureDbForPostgreSqlSyncTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsMigratePostgreSqlAzureDbForPostgreSqlSyncTaskProperties(
        item,
      ),
    MigrateSqlServerSqlDbSyncTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsMigrateSqlServerSqlDbSyncTaskProperties(
        item,
      ),
    MigrateSqlServerSqlMITaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsMigrateSqlServerSqlMITaskProperties(item),
    MigrateSqlServerSqlMISyncTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsMigrateSqlServerSqlMISyncTaskProperties(
        item,
      ),
    MigrateSqlServerSqlDbTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsMigrateSqlServerSqlDbTaskProperties(item),
    MigrateSsisTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsMigrateSsisTaskProperties(item),
    ValidateMongoDbTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsValidateMongoDbTaskProperties(item),
    ValidateOracleAzureDbForPostgreSqlSyncTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsValidateOracleAzureDbForPostgreSqlSyncTaskProperties(
        item,
      ),
    ValidateMigrationInputSqlServerSqlMITaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsValidateMigrationInputSqlServerSqlMITaskProperties(
        item,
      ),
    ValidateMigrationInputSqlServerSqlMISyncTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsValidateMigrationInputSqlServerSqlMISyncTaskProperties(
        item,
      ),
    ValidateMigrationInputSqlServerSqlDbSyncTaskProperties item =>
      ServiceTaskArgsPropertiesUnionAsValidateMigrationInputSqlServerSqlDbSyncTaskProperties(
        item,
      ),
    Map map => pulumi.decodeObject(map, ServiceTaskArgsPropertiesUnion.fromMap),
    _ => throw FormatException('Invalid ServiceTaskArgsPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['taskType']) {
    'Connect.MongoDb' =>
      ServiceTaskArgsPropertiesUnionAsConnectToMongoDbTaskProperties(
        ConnectToMongoDbTaskProperties.fromMap(map),
      ),
    'ConnectToSource.MySql' =>
      ServiceTaskArgsPropertiesUnionAsConnectToSourceMySqlTaskProperties(
        ConnectToSourceMySqlTaskProperties.fromMap(map),
      ),
    'ConnectToSource.Oracle.Sync' =>
      ServiceTaskArgsPropertiesUnionAsConnectToSourceOracleSyncTaskProperties(
        ConnectToSourceOracleSyncTaskProperties.fromMap(map),
      ),
    'ConnectToSource.PostgreSql.Sync' =>
      ServiceTaskArgsPropertiesUnionAsConnectToSourcePostgreSqlSyncTaskProperties(
        ConnectToSourcePostgreSqlSyncTaskProperties.fromMap(map),
      ),
    'ConnectToSource.SqlServer' =>
      ServiceTaskArgsPropertiesUnionAsConnectToSourceSqlServerTaskProperties(
        ConnectToSourceSqlServerTaskProperties.fromMap(map),
      ),
    'ConnectToSource.SqlServer.Sync' =>
      ServiceTaskArgsPropertiesUnionAsConnectToSourceSqlServerSyncTaskProperties(
        ConnectToSourceSqlServerSyncTaskProperties.fromMap(map),
      ),
    'ConnectToTarget.AzureDbForMySql' =>
      ServiceTaskArgsPropertiesUnionAsConnectToTargetAzureDbForMySqlTaskProperties(
        ConnectToTargetAzureDbForMySqlTaskProperties.fromMap(map),
      ),
    'ConnectToTarget.AzureDbForPostgreSql.Sync' =>
      ServiceTaskArgsPropertiesUnionAsConnectToTargetAzureDbForPostgreSqlSyncTaskProperties(
        ConnectToTargetAzureDbForPostgreSqlSyncTaskProperties.fromMap(map),
      ),
    'ConnectToTarget.AzureSqlDbMI' =>
      ServiceTaskArgsPropertiesUnionAsConnectToTargetSqlMITaskProperties(
        ConnectToTargetSqlMITaskProperties.fromMap(map),
      ),
    'ConnectToTarget.AzureSqlDbMI.Sync.LRS' =>
      ServiceTaskArgsPropertiesUnionAsConnectToTargetSqlMISyncTaskProperties(
        ConnectToTargetSqlMISyncTaskProperties.fromMap(map),
      ),
    'ConnectToTarget.Oracle.AzureDbForPostgreSql.Sync' =>
      ServiceTaskArgsPropertiesUnionAsConnectToTargetOracleAzureDbForPostgreSqlSyncTaskProperties(
        ConnectToTargetOracleAzureDbForPostgreSqlSyncTaskProperties.fromMap(
          map,
        ),
      ),
    'ConnectToTarget.SqlDb' =>
      ServiceTaskArgsPropertiesUnionAsConnectToTargetSqlDbTaskProperties(
        ConnectToTargetSqlDbTaskProperties.fromMap(map),
      ),
    'ConnectToTarget.SqlDb.Sync' =>
      ServiceTaskArgsPropertiesUnionAsConnectToTargetSqlSqlDbSyncTaskProperties(
        ConnectToTargetSqlSqlDbSyncTaskProperties.fromMap(map),
      ),
    'GetTDECertificates.Sql' =>
      ServiceTaskArgsPropertiesUnionAsGetTdeCertificatesSqlTaskProperties(
        GetTdeCertificatesSqlTaskProperties.fromMap(map),
      ),
    'GetUserTables.AzureSqlDb.Sync' =>
      ServiceTaskArgsPropertiesUnionAsGetUserTablesSqlSyncTaskProperties(
        GetUserTablesSqlSyncTaskProperties.fromMap(map),
      ),
    'GetUserTables.Sql' =>
      ServiceTaskArgsPropertiesUnionAsGetUserTablesSqlTaskProperties(
        GetUserTablesSqlTaskProperties.fromMap(map),
      ),
    'GetUserTablesMySql' =>
      ServiceTaskArgsPropertiesUnionAsGetUserTablesMySqlTaskProperties(
        GetUserTablesMySqlTaskProperties.fromMap(map),
      ),
    'GetUserTablesOracle' =>
      ServiceTaskArgsPropertiesUnionAsGetUserTablesOracleTaskProperties(
        GetUserTablesOracleTaskProperties.fromMap(map),
      ),
    'GetUserTablesPostgreSql' =>
      ServiceTaskArgsPropertiesUnionAsGetUserTablesPostgreSqlTaskProperties(
        GetUserTablesPostgreSqlTaskProperties.fromMap(map),
      ),
    'Migrate.MongoDb' =>
      ServiceTaskArgsPropertiesUnionAsMigrateMongoDbTaskProperties(
        MigrateMongoDbTaskProperties.fromMap(map),
      ),
    'Migrate.MySql.AzureDbForMySql' =>
      ServiceTaskArgsPropertiesUnionAsMigrateMySqlAzureDbForMySqlOfflineTaskProperties(
        MigrateMySqlAzureDbForMySqlOfflineTaskProperties.fromMap(map),
      ),
    'Migrate.MySql.AzureDbForMySql.Sync' =>
      ServiceTaskArgsPropertiesUnionAsMigrateMySqlAzureDbForMySqlSyncTaskProperties(
        MigrateMySqlAzureDbForMySqlSyncTaskProperties.fromMap(map),
      ),
    'Migrate.Oracle.AzureDbForPostgreSql.Sync' =>
      ServiceTaskArgsPropertiesUnionAsMigrateOracleAzureDbForPostgreSqlSyncTaskProperties(
        MigrateOracleAzureDbForPostgreSqlSyncTaskProperties.fromMap(map),
      ),
    'Migrate.PostgreSql.AzureDbForPostgreSql.SyncV2' =>
      ServiceTaskArgsPropertiesUnionAsMigratePostgreSqlAzureDbForPostgreSqlSyncTaskProperties(
        MigratePostgreSqlAzureDbForPostgreSqlSyncTaskProperties.fromMap(map),
      ),
    'Migrate.SqlServer.AzureSqlDb.Sync' =>
      ServiceTaskArgsPropertiesUnionAsMigrateSqlServerSqlDbSyncTaskProperties(
        MigrateSqlServerSqlDbSyncTaskProperties.fromMap(map),
      ),
    'Migrate.SqlServer.AzureSqlDbMI' =>
      ServiceTaskArgsPropertiesUnionAsMigrateSqlServerSqlMITaskProperties(
        MigrateSqlServerSqlMITaskProperties.fromMap(map),
      ),
    'Migrate.SqlServer.AzureSqlDbMI.Sync.LRS' =>
      ServiceTaskArgsPropertiesUnionAsMigrateSqlServerSqlMISyncTaskProperties(
        MigrateSqlServerSqlMISyncTaskProperties.fromMap(map),
      ),
    'Migrate.SqlServer.SqlDb' =>
      ServiceTaskArgsPropertiesUnionAsMigrateSqlServerSqlDbTaskProperties(
        MigrateSqlServerSqlDbTaskProperties.fromMap(map),
      ),
    'Migrate.Ssis' => ServiceTaskArgsPropertiesUnionAsMigrateSsisTaskProperties(
      MigrateSsisTaskProperties.fromMap(map),
    ),
    'Validate.MongoDb' =>
      ServiceTaskArgsPropertiesUnionAsValidateMongoDbTaskProperties(
        ValidateMongoDbTaskProperties.fromMap(map),
      ),
    'Validate.Oracle.AzureDbPostgreSql.Sync' =>
      ServiceTaskArgsPropertiesUnionAsValidateOracleAzureDbForPostgreSqlSyncTaskProperties(
        ValidateOracleAzureDbForPostgreSqlSyncTaskProperties.fromMap(map),
      ),
    'ValidateMigrationInput.SqlServer.AzureSqlDbMI' =>
      ServiceTaskArgsPropertiesUnionAsValidateMigrationInputSqlServerSqlMITaskProperties(
        ValidateMigrationInputSqlServerSqlMITaskProperties.fromMap(map),
      ),
    'ValidateMigrationInput.SqlServer.AzureSqlDbMI.Sync.LRS' =>
      ServiceTaskArgsPropertiesUnionAsValidateMigrationInputSqlServerSqlMISyncTaskProperties(
        ValidateMigrationInputSqlServerSqlMISyncTaskProperties.fromMap(map),
      ),
    'ValidateMigrationInput.SqlServer.SqlDb.Sync' =>
      ServiceTaskArgsPropertiesUnionAsValidateMigrationInputSqlServerSqlDbSyncTaskProperties(
        ValidateMigrationInputSqlServerSqlDbSyncTaskProperties.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ServiceTaskArgsPropertiesUnion discriminator',
    ),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsConnectToMongoDbTaskProperties(
  final ConnectToMongoDbTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Connect.MongoDb',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsConnectToSourceMySqlTaskProperties(
  final ConnectToSourceMySqlTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToSource.MySql',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsConnectToSourceOracleSyncTaskProperties(
  final ConnectToSourceOracleSyncTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToSource.Oracle.Sync',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsConnectToSourcePostgreSqlSyncTaskProperties(
  final ConnectToSourcePostgreSqlSyncTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToSource.PostgreSql.Sync',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsConnectToSourceSqlServerTaskProperties(
  final ConnectToSourceSqlServerTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToSource.SqlServer',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsConnectToSourceSqlServerSyncTaskProperties(
  final ConnectToSourceSqlServerSyncTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToSource.SqlServer.Sync',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsConnectToTargetAzureDbForMySqlTaskProperties(
  final ConnectToTargetAzureDbForMySqlTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToTarget.AzureDbForMySql',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsConnectToTargetAzureDbForPostgreSqlSyncTaskProperties(
  final ConnectToTargetAzureDbForPostgreSqlSyncTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToTarget.AzureDbForPostgreSql.Sync',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsConnectToTargetSqlMITaskProperties(
  final ConnectToTargetSqlMITaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToTarget.AzureSqlDbMI',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsConnectToTargetSqlMISyncTaskProperties(
  final ConnectToTargetSqlMISyncTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToTarget.AzureSqlDbMI.Sync.LRS',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsConnectToTargetOracleAzureDbForPostgreSqlSyncTaskProperties(
  final ConnectToTargetOracleAzureDbForPostgreSqlSyncTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToTarget.Oracle.AzureDbForPostgreSql.Sync',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsConnectToTargetSqlDbTaskProperties(
  final ConnectToTargetSqlDbTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToTarget.SqlDb',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsConnectToTargetSqlSqlDbSyncTaskProperties(
  final ConnectToTargetSqlSqlDbSyncTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToTarget.SqlDb.Sync',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsGetTdeCertificatesSqlTaskProperties(
  final GetTdeCertificatesSqlTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'GetTDECertificates.Sql',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsGetUserTablesSqlSyncTaskProperties(
  final GetUserTablesSqlSyncTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'GetUserTables.AzureSqlDb.Sync',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsGetUserTablesSqlTaskProperties(
  final GetUserTablesSqlTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'GetUserTables.Sql',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsGetUserTablesMySqlTaskProperties(
  final GetUserTablesMySqlTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'GetUserTablesMySql',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsGetUserTablesOracleTaskProperties(
  final GetUserTablesOracleTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'GetUserTablesOracle',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsGetUserTablesPostgreSqlTaskProperties(
  final GetUserTablesPostgreSqlTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'GetUserTablesPostgreSql',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsMigrateMongoDbTaskProperties(
  final MigrateMongoDbTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.MongoDb',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsMigrateMySqlAzureDbForMySqlOfflineTaskProperties(
  final MigrateMySqlAzureDbForMySqlOfflineTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.MySql.AzureDbForMySql',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsMigrateMySqlAzureDbForMySqlSyncTaskProperties(
  final MigrateMySqlAzureDbForMySqlSyncTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.MySql.AzureDbForMySql.Sync',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsMigrateOracleAzureDbForPostgreSqlSyncTaskProperties(
  final MigrateOracleAzureDbForPostgreSqlSyncTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.Oracle.AzureDbForPostgreSql.Sync',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsMigratePostgreSqlAzureDbForPostgreSqlSyncTaskProperties(
  final MigratePostgreSqlAzureDbForPostgreSqlSyncTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.PostgreSql.AzureDbForPostgreSql.SyncV2',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsMigrateSqlServerSqlDbSyncTaskProperties(
  final MigrateSqlServerSqlDbSyncTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.SqlServer.AzureSqlDb.Sync',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsMigrateSqlServerSqlMITaskProperties(
  final MigrateSqlServerSqlMITaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.SqlServer.AzureSqlDbMI',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsMigrateSqlServerSqlMISyncTaskProperties(
  final MigrateSqlServerSqlMISyncTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.SqlServer.AzureSqlDbMI.Sync.LRS',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsMigrateSqlServerSqlDbTaskProperties(
  final MigrateSqlServerSqlDbTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.SqlServer.SqlDb',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsMigrateSsisTaskProperties(
  final MigrateSsisTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.Ssis',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsValidateMongoDbTaskProperties(
  final ValidateMongoDbTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Validate.MongoDb',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsValidateOracleAzureDbForPostgreSqlSyncTaskProperties(
  final ValidateOracleAzureDbForPostgreSqlSyncTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Validate.Oracle.AzureDbPostgreSql.Sync',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsValidateMigrationInputSqlServerSqlMITaskProperties(
  final ValidateMigrationInputSqlServerSqlMITaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ValidateMigrationInput.SqlServer.AzureSqlDbMI',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsValidateMigrationInputSqlServerSqlMISyncTaskProperties(
  final ValidateMigrationInputSqlServerSqlMISyncTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ValidateMigrationInput.SqlServer.AzureSqlDbMI.Sync.LRS',
    ...value.toMap(),
  };
}

final class const ServiceTaskArgsPropertiesUnionAsValidateMigrationInputSqlServerSqlDbSyncTaskProperties(
  final ValidateMigrationInputSqlServerSqlDbSyncTaskProperties value,
) extends ServiceTaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ValidateMigrationInput.SqlServer.SqlDb.Sync',
    ...value.toMap(),
  };
}
