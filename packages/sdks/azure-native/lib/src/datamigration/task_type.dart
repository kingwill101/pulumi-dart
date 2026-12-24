import 'package:pulumi/pulumi.dart' as pulumi;

/// Task type.
enum TaskType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueConnectMongoDb("Connect.MongoDb"),
  valueConnectToSourceSqlServer("ConnectToSource.SqlServer"),
  valueConnectToSourceSqlServerSync("ConnectToSource.SqlServer.Sync"),
  valueConnectToSourcePostgreSqlSync("ConnectToSource.PostgreSql.Sync"),
  valueConnectToSourceMySql("ConnectToSource.MySql"),
  valueConnectToSourceOracleSync("ConnectToSource.Oracle.Sync"),
  valueConnectToTargetSqlDb("ConnectToTarget.SqlDb"),
  valueConnectToTargetSqlDbSync("ConnectToTarget.SqlDb.Sync"),
  valueConnectToTargetAzureDbForPostgreSqlSync(
    "ConnectToTarget.AzureDbForPostgreSql.Sync",
  ),
  valueConnectToTargetOracleAzureDbForPostgreSqlSync(
    "ConnectToTarget.Oracle.AzureDbForPostgreSql.Sync",
  ),
  valueConnectToTargetAzureSqlDbMI("ConnectToTarget.AzureSqlDbMI"),
  valueConnectToTargetAzureSqlDbMISyncLRS(
    "ConnectToTarget.AzureSqlDbMI.Sync.LRS",
  ),
  valueConnectToTargetAzureDbForMySql("ConnectToTarget.AzureDbForMySql"),
  valueGetUserTablesSql("GetUserTables.Sql"),
  valueGetUserTablesAzureSqlDbSync("GetUserTables.AzureSqlDb.Sync"),
  valueGetUserTablesOracle("GetUserTablesOracle"),
  valueGetUserTablesPostgreSql("GetUserTablesPostgreSql"),
  valueGetUserTablesMySql("GetUserTablesMySql"),
  valueMigrateMongoDb("Migrate.MongoDb"),
  valueMigrateSqlServerAzureSqlDbMI("Migrate.SqlServer.AzureSqlDbMI"),
  valueMigrateSqlServerAzureSqlDbMISyncLRS(
    "Migrate.SqlServer.AzureSqlDbMI.Sync.LRS",
  ),
  valueMigrateSqlServerSqlDb("Migrate.SqlServer.SqlDb"),
  valueMigrateSqlServerAzureSqlDbSync("Migrate.SqlServer.AzureSqlDb.Sync"),
  valueMigrateMySqlAzureDbForMySqlSync("Migrate.MySql.AzureDbForMySql.Sync"),
  valueMigrateMySqlAzureDbForMySql("Migrate.MySql.AzureDbForMySql"),
  valueMigratePostgreSqlAzureDbForPostgreSqlSyncV2(
    "Migrate.PostgreSql.AzureDbForPostgreSql.SyncV2",
  ),
  valueMigrateOracleAzureDbForPostgreSqlSync(
    "Migrate.Oracle.AzureDbForPostgreSql.Sync",
  ),
  valueValidateMigrationInputSqlServerSqlDbSync(
    "ValidateMigrationInput.SqlServer.SqlDb.Sync",
  ),
  valueValidateMigrationInputSqlServerAzureSqlDbMI(
    "ValidateMigrationInput.SqlServer.AzureSqlDbMI",
  ),
  valueValidateMigrationInputSqlServerAzureSqlDbMISyncLRS(
    "ValidateMigrationInput.SqlServer.AzureSqlDbMI.Sync.LRS",
  ),
  valueValidateMongoDb("Validate.MongoDb"),
  valueValidateOracleAzureDbPostgreSqlSync(
    "Validate.Oracle.AzureDbPostgreSql.Sync",
  ),
  valueGetTDECertificatesSql("GetTDECertificates.Sql"),
  valueMigrateSsis("Migrate.Ssis"),
  valueServiceCheckOCI("Service.Check.OCI"),
  valueServiceUploadOCI("Service.Upload.OCI"),
  valueServiceInstallOCI("Service.Install.OCI"),
  valueMigrateSchemaSqlServerSqlDb("MigrateSchemaSqlServerSqlDb");

  static TaskType fromValue(String value) => switch (value) {
    "Connect.MongoDb" => .valueConnectMongoDb,
    "ConnectToSource.SqlServer" => .valueConnectToSourceSqlServer,
    "ConnectToSource.SqlServer.Sync" => .valueConnectToSourceSqlServerSync,
    "ConnectToSource.PostgreSql.Sync" => .valueConnectToSourcePostgreSqlSync,
    "ConnectToSource.MySql" => .valueConnectToSourceMySql,
    "ConnectToSource.Oracle.Sync" => .valueConnectToSourceOracleSync,
    "ConnectToTarget.SqlDb" => .valueConnectToTargetSqlDb,
    "ConnectToTarget.SqlDb.Sync" => .valueConnectToTargetSqlDbSync,
    "ConnectToTarget.AzureDbForPostgreSql.Sync" =>
      .valueConnectToTargetAzureDbForPostgreSqlSync,
    "ConnectToTarget.Oracle.AzureDbForPostgreSql.Sync" =>
      .valueConnectToTargetOracleAzureDbForPostgreSqlSync,
    "ConnectToTarget.AzureSqlDbMI" => .valueConnectToTargetAzureSqlDbMI,
    "ConnectToTarget.AzureSqlDbMI.Sync.LRS" =>
      .valueConnectToTargetAzureSqlDbMISyncLRS,
    "ConnectToTarget.AzureDbForMySql" => .valueConnectToTargetAzureDbForMySql,
    "GetUserTables.Sql" => .valueGetUserTablesSql,
    "GetUserTables.AzureSqlDb.Sync" => .valueGetUserTablesAzureSqlDbSync,
    "GetUserTablesOracle" => .valueGetUserTablesOracle,
    "GetUserTablesPostgreSql" => .valueGetUserTablesPostgreSql,
    "GetUserTablesMySql" => .valueGetUserTablesMySql,
    "Migrate.MongoDb" => .valueMigrateMongoDb,
    "Migrate.SqlServer.AzureSqlDbMI" => .valueMigrateSqlServerAzureSqlDbMI,
    "Migrate.SqlServer.AzureSqlDbMI.Sync.LRS" =>
      .valueMigrateSqlServerAzureSqlDbMISyncLRS,
    "Migrate.SqlServer.SqlDb" => .valueMigrateSqlServerSqlDb,
    "Migrate.SqlServer.AzureSqlDb.Sync" => .valueMigrateSqlServerAzureSqlDbSync,
    "Migrate.MySql.AzureDbForMySql.Sync" =>
      .valueMigrateMySqlAzureDbForMySqlSync,
    "Migrate.MySql.AzureDbForMySql" => .valueMigrateMySqlAzureDbForMySql,
    "Migrate.PostgreSql.AzureDbForPostgreSql.SyncV2" =>
      .valueMigratePostgreSqlAzureDbForPostgreSqlSyncV2,
    "Migrate.Oracle.AzureDbForPostgreSql.Sync" =>
      .valueMigrateOracleAzureDbForPostgreSqlSync,
    "ValidateMigrationInput.SqlServer.SqlDb.Sync" =>
      .valueValidateMigrationInputSqlServerSqlDbSync,
    "ValidateMigrationInput.SqlServer.AzureSqlDbMI" =>
      .valueValidateMigrationInputSqlServerAzureSqlDbMI,
    "ValidateMigrationInput.SqlServer.AzureSqlDbMI.Sync.LRS" =>
      .valueValidateMigrationInputSqlServerAzureSqlDbMISyncLRS,
    "Validate.MongoDb" => .valueValidateMongoDb,
    "Validate.Oracle.AzureDbPostgreSql.Sync" =>
      .valueValidateOracleAzureDbPostgreSqlSync,
    "GetTDECertificates.Sql" => .valueGetTDECertificatesSql,
    "Migrate.Ssis" => .valueMigrateSsis,
    "Service.Check.OCI" => .valueServiceCheckOCI,
    "Service.Upload.OCI" => .valueServiceUploadOCI,
    "Service.Install.OCI" => .valueServiceInstallOCI,
    "MigrateSchemaSqlServerSqlDb" => .valueMigrateSchemaSqlServerSqlDb,
    _ => throw ArgumentError('Unknown TaskType value: $value'),
  };
}
