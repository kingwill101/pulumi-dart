import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_misync_complete_command_properties_response.dart';
import 'migrate_oracle_azure_db_postgre_sql_sync_task_input_response.dart';
import 'migrate_oracle_azure_db_postgre_sql_sync_task_output_database_error_response.dart';
import 'migrate_oracle_azure_db_postgre_sql_sync_task_output_database_level_response.dart';
import 'migrate_oracle_azure_db_postgre_sql_sync_task_output_error_response.dart';
import 'migrate_oracle_azure_db_postgre_sql_sync_task_output_migration_level_response.dart';
import 'migrate_oracle_azure_db_postgre_sql_sync_task_output_table_level_response.dart';
import 'migrate_sync_complete_command_properties_response.dart';
import 'odata_error_response.dart';

/// Properties for the task that migrates Oracle to Azure Database for PostgreSQL for online migrations
class const MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse({
  /// Key value pairs of client data to attach meta data information to task
  final pulumi.Input<Map<String, String>?>? clientData,

  /// Array of command properties.
  required final pulumi.Input<List<dynamic>> commands,

  /// Array of errors. This is ignored if submitted.
  required final pulumi.Input<List<ODataErrorResponse>> errors,

  /// Task input
  final pulumi.Input<MigrateOracleAzureDbPostgreSqlSyncTaskInputResponse?>?
  input,

  /// Task output. This is ignored if submitted.
  required final pulumi.Input<List<dynamic>> output,

  /// The state of the task. This is ignored if submitted.
  required final pulumi.Input<String> state,

  /// Task type.
  /// Expected value is 'Migrate.Oracle.AzureDbForPostgreSql.Sync'.
  required final pulumi.Input<String> taskType,
}) {
  /// Typed view of [commands].
  pulumi.Output<
    List<
      MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion
    >
  >
  get commandsValue =>
      commands.toOutput().apply<
        List<
          MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion
        >
      >(
        (items) =>
            pulumi.decodeList<
              MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion
            >(
              items,
              MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion
                  .fromValue,
            ),
      );

  /// Typed view of [output].
  pulumi.Output<
    List<MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnion>
  >
  get outputValue =>
      output.toOutput().apply<
        List<
          MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnion
        >
      >(
        (items) =>
            pulumi.decodeList<
              MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnion
            >(
              items,
              MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnion
                  .fromValue,
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientData': ?clientData,
      'commands': commands,
      'errors':
          pulumi.Input.mapInputValue<
            List<ODataErrorResponse>,
            List<Map<String, dynamic>>
          >(
            errors,
            (value) =>
                pulumi.Input.encodeList<
                  ODataErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'input':
          ?pulumi.Input.mapOptionalInputValue<
            MigrateOracleAzureDbPostgreSqlSyncTaskInputResponse,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'output': output,
      'state': state,
      'taskType': taskType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientData: pulumi.decodeOptionalInput(
        map['clientData'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      commands: pulumi.decodeInput(
        map['commands'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      errors: pulumi.decodeInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(value, ODataErrorResponse.fromMap),
      ),
      input: pulumi.decodeOptionalObjectInput(
        map['input'],
        MigrateOracleAzureDbPostgreSqlSyncTaskInputResponse.fromMap,
      ),
      output: pulumi.decodeInput(
        map['output'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      taskType: pulumi.decodeInput(map['taskType'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'commandType' wire property.
sealed class MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion
    item =>
      item,
    MigrateMISyncCompleteCommandPropertiesResponse item =>
      MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        item,
      ),
    MigrateSyncCompleteCommandPropertiesResponse item =>
      MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['commandType']) {
    'Migrate.SqlServer.AzureDbSqlMi.Complete' =>
      MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        MigrateMISyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    'Migrate.Sync.Complete.Database' =>
      MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        MigrateSyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion discriminator',
    ),
  };
}

final class const MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
  final MigrateMISyncCompleteCommandPropertiesResponse value,
) extends
    MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.SqlServer.AzureDbSqlMi.Complete',
    ...value.toMap(),
  };
}

final class const MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
  final MigrateSyncCompleteCommandPropertiesResponse value,
) extends
    MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.Sync.Complete.Database',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'resultType' wire property.
sealed class MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnion
    item =>
      item,
    MigrateOracleAzureDbPostgreSqlSyncTaskOutputDatabaseErrorResponse item =>
      MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigrateOracleAzureDbPostgreSqlSyncTaskOutputDatabaseErrorResponse(
        item,
      ),
    MigrateOracleAzureDbPostgreSqlSyncTaskOutputDatabaseLevelResponse item =>
      MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigrateOracleAzureDbPostgreSqlSyncTaskOutputDatabaseLevelResponse(
        item,
      ),
    MigrateOracleAzureDbPostgreSqlSyncTaskOutputErrorResponse item =>
      MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigrateOracleAzureDbPostgreSqlSyncTaskOutputErrorResponse(
        item,
      ),
    MigrateOracleAzureDbPostgreSqlSyncTaskOutputMigrationLevelResponse item =>
      MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigrateOracleAzureDbPostgreSqlSyncTaskOutputMigrationLevelResponse(
        item,
      ),
    MigrateOracleAzureDbPostgreSqlSyncTaskOutputTableLevelResponse item =>
      MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigrateOracleAzureDbPostgreSqlSyncTaskOutputTableLevelResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['resultType']) {
    'DatabaseLevelErrorOutput' =>
      MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigrateOracleAzureDbPostgreSqlSyncTaskOutputDatabaseErrorResponse(
        MigrateOracleAzureDbPostgreSqlSyncTaskOutputDatabaseErrorResponse.fromMap(
          map,
        ),
      ),
    'DatabaseLevelOutput' =>
      MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigrateOracleAzureDbPostgreSqlSyncTaskOutputDatabaseLevelResponse(
        MigrateOracleAzureDbPostgreSqlSyncTaskOutputDatabaseLevelResponse.fromMap(
          map,
        ),
      ),
    'ErrorOutput' =>
      MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigrateOracleAzureDbPostgreSqlSyncTaskOutputErrorResponse(
        MigrateOracleAzureDbPostgreSqlSyncTaskOutputErrorResponse.fromMap(map),
      ),
    'MigrationLevelOutput' =>
      MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigrateOracleAzureDbPostgreSqlSyncTaskOutputMigrationLevelResponse(
        MigrateOracleAzureDbPostgreSqlSyncTaskOutputMigrationLevelResponse.fromMap(
          map,
        ),
      ),
    'TableLevelOutput' =>
      MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigrateOracleAzureDbPostgreSqlSyncTaskOutputTableLevelResponse(
        MigrateOracleAzureDbPostgreSqlSyncTaskOutputTableLevelResponse.fromMap(
          map,
        ),
      ),
    _ => throw FormatException(
      'Unknown MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnion discriminator',
    ),
  };
}

final class const MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigrateOracleAzureDbPostgreSqlSyncTaskOutputDatabaseErrorResponse(
  final MigrateOracleAzureDbPostgreSqlSyncTaskOutputDatabaseErrorResponse value,
) extends
    MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'DatabaseLevelErrorOutput',
    ...value.toMap(),
  };
}

final class const MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigrateOracleAzureDbPostgreSqlSyncTaskOutputDatabaseLevelResponse(
  final MigrateOracleAzureDbPostgreSqlSyncTaskOutputDatabaseLevelResponse value,
) extends
    MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'DatabaseLevelOutput',
    ...value.toMap(),
  };
}

final class const MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigrateOracleAzureDbPostgreSqlSyncTaskOutputErrorResponse(
  final MigrateOracleAzureDbPostgreSqlSyncTaskOutputErrorResponse value,
) extends
    MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'ErrorOutput',
    ...value.toMap(),
  };
}

final class const MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigrateOracleAzureDbPostgreSqlSyncTaskOutputMigrationLevelResponse(
  final MigrateOracleAzureDbPostgreSqlSyncTaskOutputMigrationLevelResponse
  value,
) extends
    MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'MigrationLevelOutput',
    ...value.toMap(),
  };
}

final class const MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigrateOracleAzureDbPostgreSqlSyncTaskOutputTableLevelResponse(
  final MigrateOracleAzureDbPostgreSqlSyncTaskOutputTableLevelResponse value,
) extends
    MigrateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'TableLevelOutput',
    ...value.toMap(),
  };
}
