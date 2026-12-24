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

/// {@template pulumi_datamigration_task_args_doc}
/// The set of arguments for Task.
/// {@endtemplate}
/// {@macro pulumi_datamigration_task_args_doc}
class const TaskArgs({
  /// Name of the resource group
  required final pulumi.Input<String> groupName,

  /// Name of the project
  required final pulumi.Input<String> projectName,

  /// Custom task properties
  final pulumi.Input<dynamic>? properties,

  /// Name of the service
  required final pulumi.Input<String> serviceName,

  /// Name of the Task
  final pulumi.Input<String?>? taskName,
}) {
  /// Typed view of [properties].
  pulumi.Output<TaskArgsPropertiesUnion?>? get propertiesValue =>
      switch (properties) {
        null => null,
        final input => pulumi.decodeUnionInput<TaskArgsPropertiesUnion?>(
          input,
          (value) =>
              value == null ? null : TaskArgsPropertiesUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupName': groupName,
      'projectName': projectName,
      'properties': ?properties,
      'serviceName': serviceName,
      'taskName': ?taskName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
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
sealed class TaskArgsPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    TaskArgsPropertiesUnion item => item,
    ConnectToMongoDbTaskProperties item =>
      TaskArgsPropertiesUnionAsConnectToMongoDbTaskProperties(item),
    ConnectToSourceMySqlTaskProperties item =>
      TaskArgsPropertiesUnionAsConnectToSourceMySqlTaskProperties(item),
    ConnectToSourceOracleSyncTaskProperties item =>
      TaskArgsPropertiesUnionAsConnectToSourceOracleSyncTaskProperties(item),
    ConnectToSourcePostgreSqlSyncTaskProperties item =>
      TaskArgsPropertiesUnionAsConnectToSourcePostgreSqlSyncTaskProperties(
        item,
      ),
    ConnectToSourceSqlServerTaskProperties item =>
      TaskArgsPropertiesUnionAsConnectToSourceSqlServerTaskProperties(item),
    ConnectToSourceSqlServerSyncTaskProperties item =>
      TaskArgsPropertiesUnionAsConnectToSourceSqlServerSyncTaskProperties(item),
    ConnectToTargetAzureDbForMySqlTaskProperties item =>
      TaskArgsPropertiesUnionAsConnectToTargetAzureDbForMySqlTaskProperties(
        item,
      ),
    ConnectToTargetAzureDbForPostgreSqlSyncTaskProperties item =>
      TaskArgsPropertiesUnionAsConnectToTargetAzureDbForPostgreSqlSyncTaskProperties(
        item,
      ),
    ConnectToTargetSqlMITaskProperties item =>
      TaskArgsPropertiesUnionAsConnectToTargetSqlMITaskProperties(item),
    ConnectToTargetSqlMISyncTaskProperties item =>
      TaskArgsPropertiesUnionAsConnectToTargetSqlMISyncTaskProperties(item),
    ConnectToTargetOracleAzureDbForPostgreSqlSyncTaskProperties item =>
      TaskArgsPropertiesUnionAsConnectToTargetOracleAzureDbForPostgreSqlSyncTaskProperties(
        item,
      ),
    ConnectToTargetSqlDbTaskProperties item =>
      TaskArgsPropertiesUnionAsConnectToTargetSqlDbTaskProperties(item),
    ConnectToTargetSqlSqlDbSyncTaskProperties item =>
      TaskArgsPropertiesUnionAsConnectToTargetSqlSqlDbSyncTaskProperties(item),
    GetTdeCertificatesSqlTaskProperties item =>
      TaskArgsPropertiesUnionAsGetTdeCertificatesSqlTaskProperties(item),
    GetUserTablesSqlSyncTaskProperties item =>
      TaskArgsPropertiesUnionAsGetUserTablesSqlSyncTaskProperties(item),
    GetUserTablesSqlTaskProperties item =>
      TaskArgsPropertiesUnionAsGetUserTablesSqlTaskProperties(item),
    GetUserTablesMySqlTaskProperties item =>
      TaskArgsPropertiesUnionAsGetUserTablesMySqlTaskProperties(item),
    GetUserTablesOracleTaskProperties item =>
      TaskArgsPropertiesUnionAsGetUserTablesOracleTaskProperties(item),
    GetUserTablesPostgreSqlTaskProperties item =>
      TaskArgsPropertiesUnionAsGetUserTablesPostgreSqlTaskProperties(item),
    MigrateMongoDbTaskProperties item =>
      TaskArgsPropertiesUnionAsMigrateMongoDbTaskProperties(item),
    MigrateMySqlAzureDbForMySqlOfflineTaskProperties item =>
      TaskArgsPropertiesUnionAsMigrateMySqlAzureDbForMySqlOfflineTaskProperties(
        item,
      ),
    MigrateMySqlAzureDbForMySqlSyncTaskProperties item =>
      TaskArgsPropertiesUnionAsMigrateMySqlAzureDbForMySqlSyncTaskProperties(
        item,
      ),
    MigrateOracleAzureDbForPostgreSqlSyncTaskProperties item =>
      TaskArgsPropertiesUnionAsMigrateOracleAzureDbForPostgreSqlSyncTaskProperties(
        item,
      ),
    MigratePostgreSqlAzureDbForPostgreSqlSyncTaskProperties item =>
      TaskArgsPropertiesUnionAsMigratePostgreSqlAzureDbForPostgreSqlSyncTaskProperties(
        item,
      ),
    MigrateSqlServerSqlDbSyncTaskProperties item =>
      TaskArgsPropertiesUnionAsMigrateSqlServerSqlDbSyncTaskProperties(item),
    MigrateSqlServerSqlMITaskProperties item =>
      TaskArgsPropertiesUnionAsMigrateSqlServerSqlMITaskProperties(item),
    MigrateSqlServerSqlMISyncTaskProperties item =>
      TaskArgsPropertiesUnionAsMigrateSqlServerSqlMISyncTaskProperties(item),
    MigrateSqlServerSqlDbTaskProperties item =>
      TaskArgsPropertiesUnionAsMigrateSqlServerSqlDbTaskProperties(item),
    MigrateSsisTaskProperties item =>
      TaskArgsPropertiesUnionAsMigrateSsisTaskProperties(item),
    ValidateMongoDbTaskProperties item =>
      TaskArgsPropertiesUnionAsValidateMongoDbTaskProperties(item),
    ValidateOracleAzureDbForPostgreSqlSyncTaskProperties item =>
      TaskArgsPropertiesUnionAsValidateOracleAzureDbForPostgreSqlSyncTaskProperties(
        item,
      ),
    ValidateMigrationInputSqlServerSqlMITaskProperties item =>
      TaskArgsPropertiesUnionAsValidateMigrationInputSqlServerSqlMITaskProperties(
        item,
      ),
    ValidateMigrationInputSqlServerSqlMISyncTaskProperties item =>
      TaskArgsPropertiesUnionAsValidateMigrationInputSqlServerSqlMISyncTaskProperties(
        item,
      ),
    ValidateMigrationInputSqlServerSqlDbSyncTaskProperties item =>
      TaskArgsPropertiesUnionAsValidateMigrationInputSqlServerSqlDbSyncTaskProperties(
        item,
      ),
    Map map => pulumi.decodeObject(map, TaskArgsPropertiesUnion.fromMap),
    _ => throw FormatException('Invalid TaskArgsPropertiesUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['taskType']) {
    'Connect.MongoDb' =>
      TaskArgsPropertiesUnionAsConnectToMongoDbTaskProperties(
        ConnectToMongoDbTaskProperties.fromMap(map),
      ),
    'ConnectToSource.MySql' =>
      TaskArgsPropertiesUnionAsConnectToSourceMySqlTaskProperties(
        ConnectToSourceMySqlTaskProperties.fromMap(map),
      ),
    'ConnectToSource.Oracle.Sync' =>
      TaskArgsPropertiesUnionAsConnectToSourceOracleSyncTaskProperties(
        ConnectToSourceOracleSyncTaskProperties.fromMap(map),
      ),
    'ConnectToSource.PostgreSql.Sync' =>
      TaskArgsPropertiesUnionAsConnectToSourcePostgreSqlSyncTaskProperties(
        ConnectToSourcePostgreSqlSyncTaskProperties.fromMap(map),
      ),
    'ConnectToSource.SqlServer' =>
      TaskArgsPropertiesUnionAsConnectToSourceSqlServerTaskProperties(
        ConnectToSourceSqlServerTaskProperties.fromMap(map),
      ),
    'ConnectToSource.SqlServer.Sync' =>
      TaskArgsPropertiesUnionAsConnectToSourceSqlServerSyncTaskProperties(
        ConnectToSourceSqlServerSyncTaskProperties.fromMap(map),
      ),
    'ConnectToTarget.AzureDbForMySql' =>
      TaskArgsPropertiesUnionAsConnectToTargetAzureDbForMySqlTaskProperties(
        ConnectToTargetAzureDbForMySqlTaskProperties.fromMap(map),
      ),
    'ConnectToTarget.AzureDbForPostgreSql.Sync' =>
      TaskArgsPropertiesUnionAsConnectToTargetAzureDbForPostgreSqlSyncTaskProperties(
        ConnectToTargetAzureDbForPostgreSqlSyncTaskProperties.fromMap(map),
      ),
    'ConnectToTarget.AzureSqlDbMI' =>
      TaskArgsPropertiesUnionAsConnectToTargetSqlMITaskProperties(
        ConnectToTargetSqlMITaskProperties.fromMap(map),
      ),
    'ConnectToTarget.AzureSqlDbMI.Sync.LRS' =>
      TaskArgsPropertiesUnionAsConnectToTargetSqlMISyncTaskProperties(
        ConnectToTargetSqlMISyncTaskProperties.fromMap(map),
      ),
    'ConnectToTarget.Oracle.AzureDbForPostgreSql.Sync' =>
      TaskArgsPropertiesUnionAsConnectToTargetOracleAzureDbForPostgreSqlSyncTaskProperties(
        ConnectToTargetOracleAzureDbForPostgreSqlSyncTaskProperties.fromMap(
          map,
        ),
      ),
    'ConnectToTarget.SqlDb' =>
      TaskArgsPropertiesUnionAsConnectToTargetSqlDbTaskProperties(
        ConnectToTargetSqlDbTaskProperties.fromMap(map),
      ),
    'ConnectToTarget.SqlDb.Sync' =>
      TaskArgsPropertiesUnionAsConnectToTargetSqlSqlDbSyncTaskProperties(
        ConnectToTargetSqlSqlDbSyncTaskProperties.fromMap(map),
      ),
    'GetTDECertificates.Sql' =>
      TaskArgsPropertiesUnionAsGetTdeCertificatesSqlTaskProperties(
        GetTdeCertificatesSqlTaskProperties.fromMap(map),
      ),
    'GetUserTables.AzureSqlDb.Sync' =>
      TaskArgsPropertiesUnionAsGetUserTablesSqlSyncTaskProperties(
        GetUserTablesSqlSyncTaskProperties.fromMap(map),
      ),
    'GetUserTables.Sql' =>
      TaskArgsPropertiesUnionAsGetUserTablesSqlTaskProperties(
        GetUserTablesSqlTaskProperties.fromMap(map),
      ),
    'GetUserTablesMySql' =>
      TaskArgsPropertiesUnionAsGetUserTablesMySqlTaskProperties(
        GetUserTablesMySqlTaskProperties.fromMap(map),
      ),
    'GetUserTablesOracle' =>
      TaskArgsPropertiesUnionAsGetUserTablesOracleTaskProperties(
        GetUserTablesOracleTaskProperties.fromMap(map),
      ),
    'GetUserTablesPostgreSql' =>
      TaskArgsPropertiesUnionAsGetUserTablesPostgreSqlTaskProperties(
        GetUserTablesPostgreSqlTaskProperties.fromMap(map),
      ),
    'Migrate.MongoDb' => TaskArgsPropertiesUnionAsMigrateMongoDbTaskProperties(
      MigrateMongoDbTaskProperties.fromMap(map),
    ),
    'Migrate.MySql.AzureDbForMySql' =>
      TaskArgsPropertiesUnionAsMigrateMySqlAzureDbForMySqlOfflineTaskProperties(
        MigrateMySqlAzureDbForMySqlOfflineTaskProperties.fromMap(map),
      ),
    'Migrate.MySql.AzureDbForMySql.Sync' =>
      TaskArgsPropertiesUnionAsMigrateMySqlAzureDbForMySqlSyncTaskProperties(
        MigrateMySqlAzureDbForMySqlSyncTaskProperties.fromMap(map),
      ),
    'Migrate.Oracle.AzureDbForPostgreSql.Sync' =>
      TaskArgsPropertiesUnionAsMigrateOracleAzureDbForPostgreSqlSyncTaskProperties(
        MigrateOracleAzureDbForPostgreSqlSyncTaskProperties.fromMap(map),
      ),
    'Migrate.PostgreSql.AzureDbForPostgreSql.SyncV2' =>
      TaskArgsPropertiesUnionAsMigratePostgreSqlAzureDbForPostgreSqlSyncTaskProperties(
        MigratePostgreSqlAzureDbForPostgreSqlSyncTaskProperties.fromMap(map),
      ),
    'Migrate.SqlServer.AzureSqlDb.Sync' =>
      TaskArgsPropertiesUnionAsMigrateSqlServerSqlDbSyncTaskProperties(
        MigrateSqlServerSqlDbSyncTaskProperties.fromMap(map),
      ),
    'Migrate.SqlServer.AzureSqlDbMI' =>
      TaskArgsPropertiesUnionAsMigrateSqlServerSqlMITaskProperties(
        MigrateSqlServerSqlMITaskProperties.fromMap(map),
      ),
    'Migrate.SqlServer.AzureSqlDbMI.Sync.LRS' =>
      TaskArgsPropertiesUnionAsMigrateSqlServerSqlMISyncTaskProperties(
        MigrateSqlServerSqlMISyncTaskProperties.fromMap(map),
      ),
    'Migrate.SqlServer.SqlDb' =>
      TaskArgsPropertiesUnionAsMigrateSqlServerSqlDbTaskProperties(
        MigrateSqlServerSqlDbTaskProperties.fromMap(map),
      ),
    'Migrate.Ssis' => TaskArgsPropertiesUnionAsMigrateSsisTaskProperties(
      MigrateSsisTaskProperties.fromMap(map),
    ),
    'Validate.MongoDb' =>
      TaskArgsPropertiesUnionAsValidateMongoDbTaskProperties(
        ValidateMongoDbTaskProperties.fromMap(map),
      ),
    'Validate.Oracle.AzureDbPostgreSql.Sync' =>
      TaskArgsPropertiesUnionAsValidateOracleAzureDbForPostgreSqlSyncTaskProperties(
        ValidateOracleAzureDbForPostgreSqlSyncTaskProperties.fromMap(map),
      ),
    'ValidateMigrationInput.SqlServer.AzureSqlDbMI' =>
      TaskArgsPropertiesUnionAsValidateMigrationInputSqlServerSqlMITaskProperties(
        ValidateMigrationInputSqlServerSqlMITaskProperties.fromMap(map),
      ),
    'ValidateMigrationInput.SqlServer.AzureSqlDbMI.Sync.LRS' =>
      TaskArgsPropertiesUnionAsValidateMigrationInputSqlServerSqlMISyncTaskProperties(
        ValidateMigrationInputSqlServerSqlMISyncTaskProperties.fromMap(map),
      ),
    'ValidateMigrationInput.SqlServer.SqlDb.Sync' =>
      TaskArgsPropertiesUnionAsValidateMigrationInputSqlServerSqlDbSyncTaskProperties(
        ValidateMigrationInputSqlServerSqlDbSyncTaskProperties.fromMap(map),
      ),
    _ => throw FormatException('Unknown TaskArgsPropertiesUnion discriminator'),
  };
}

final class const TaskArgsPropertiesUnionAsConnectToMongoDbTaskProperties(
  final ConnectToMongoDbTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Connect.MongoDb',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsConnectToSourceMySqlTaskProperties(
  final ConnectToSourceMySqlTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToSource.MySql',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsConnectToSourceOracleSyncTaskProperties(
  final ConnectToSourceOracleSyncTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToSource.Oracle.Sync',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsConnectToSourcePostgreSqlSyncTaskProperties(
  final ConnectToSourcePostgreSqlSyncTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToSource.PostgreSql.Sync',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsConnectToSourceSqlServerTaskProperties(
  final ConnectToSourceSqlServerTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToSource.SqlServer',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsConnectToSourceSqlServerSyncTaskProperties(
  final ConnectToSourceSqlServerSyncTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToSource.SqlServer.Sync',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsConnectToTargetAzureDbForMySqlTaskProperties(
  final ConnectToTargetAzureDbForMySqlTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToTarget.AzureDbForMySql',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsConnectToTargetAzureDbForPostgreSqlSyncTaskProperties(
  final ConnectToTargetAzureDbForPostgreSqlSyncTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToTarget.AzureDbForPostgreSql.Sync',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsConnectToTargetSqlMITaskProperties(
  final ConnectToTargetSqlMITaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToTarget.AzureSqlDbMI',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsConnectToTargetSqlMISyncTaskProperties(
  final ConnectToTargetSqlMISyncTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToTarget.AzureSqlDbMI.Sync.LRS',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsConnectToTargetOracleAzureDbForPostgreSqlSyncTaskProperties(
  final ConnectToTargetOracleAzureDbForPostgreSqlSyncTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToTarget.Oracle.AzureDbForPostgreSql.Sync',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsConnectToTargetSqlDbTaskProperties(
  final ConnectToTargetSqlDbTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToTarget.SqlDb',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsConnectToTargetSqlSqlDbSyncTaskProperties(
  final ConnectToTargetSqlSqlDbSyncTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ConnectToTarget.SqlDb.Sync',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsGetTdeCertificatesSqlTaskProperties(
  final GetTdeCertificatesSqlTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'GetTDECertificates.Sql',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsGetUserTablesSqlSyncTaskProperties(
  final GetUserTablesSqlSyncTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'GetUserTables.AzureSqlDb.Sync',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsGetUserTablesSqlTaskProperties(
  final GetUserTablesSqlTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'GetUserTables.Sql',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsGetUserTablesMySqlTaskProperties(
  final GetUserTablesMySqlTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'GetUserTablesMySql',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsGetUserTablesOracleTaskProperties(
  final GetUserTablesOracleTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'GetUserTablesOracle',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsGetUserTablesPostgreSqlTaskProperties(
  final GetUserTablesPostgreSqlTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'GetUserTablesPostgreSql',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsMigrateMongoDbTaskProperties(
  final MigrateMongoDbTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.MongoDb',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsMigrateMySqlAzureDbForMySqlOfflineTaskProperties(
  final MigrateMySqlAzureDbForMySqlOfflineTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.MySql.AzureDbForMySql',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsMigrateMySqlAzureDbForMySqlSyncTaskProperties(
  final MigrateMySqlAzureDbForMySqlSyncTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.MySql.AzureDbForMySql.Sync',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsMigrateOracleAzureDbForPostgreSqlSyncTaskProperties(
  final MigrateOracleAzureDbForPostgreSqlSyncTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.Oracle.AzureDbForPostgreSql.Sync',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsMigratePostgreSqlAzureDbForPostgreSqlSyncTaskProperties(
  final MigratePostgreSqlAzureDbForPostgreSqlSyncTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.PostgreSql.AzureDbForPostgreSql.SyncV2',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsMigrateSqlServerSqlDbSyncTaskProperties(
  final MigrateSqlServerSqlDbSyncTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.SqlServer.AzureSqlDb.Sync',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsMigrateSqlServerSqlMITaskProperties(
  final MigrateSqlServerSqlMITaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.SqlServer.AzureSqlDbMI',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsMigrateSqlServerSqlMISyncTaskProperties(
  final MigrateSqlServerSqlMISyncTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.SqlServer.AzureSqlDbMI.Sync.LRS',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsMigrateSqlServerSqlDbTaskProperties(
  final MigrateSqlServerSqlDbTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.SqlServer.SqlDb',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsMigrateSsisTaskProperties(
  final MigrateSsisTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Migrate.Ssis',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsValidateMongoDbTaskProperties(
  final ValidateMongoDbTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Validate.MongoDb',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsValidateOracleAzureDbForPostgreSqlSyncTaskProperties(
  final ValidateOracleAzureDbForPostgreSqlSyncTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'Validate.Oracle.AzureDbPostgreSql.Sync',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsValidateMigrationInputSqlServerSqlMITaskProperties(
  final ValidateMigrationInputSqlServerSqlMITaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ValidateMigrationInput.SqlServer.AzureSqlDbMI',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsValidateMigrationInputSqlServerSqlMISyncTaskProperties(
  final ValidateMigrationInputSqlServerSqlMISyncTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ValidateMigrationInput.SqlServer.AzureSqlDbMI.Sync.LRS',
    ...value.toMap(),
  };
}

final class const TaskArgsPropertiesUnionAsValidateMigrationInputSqlServerSqlDbSyncTaskProperties(
  final ValidateMigrationInputSqlServerSqlDbSyncTaskProperties value,
) extends TaskArgsPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'taskType': 'ValidateMigrationInput.SqlServer.SqlDb.Sync',
    ...value.toMap(),
  };
}
