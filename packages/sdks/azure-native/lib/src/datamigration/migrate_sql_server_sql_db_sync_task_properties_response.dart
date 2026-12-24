import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_misync_complete_command_properties_response.dart';
import 'migrate_sql_server_sql_db_sync_task_input_response.dart';
import 'migrate_sql_server_sql_db_sync_task_output_database_error_response.dart';
import 'migrate_sql_server_sql_db_sync_task_output_database_level_response.dart';
import 'migrate_sql_server_sql_db_sync_task_output_error_response.dart';
import 'migrate_sql_server_sql_db_sync_task_output_migration_level_response.dart';
import 'migrate_sql_server_sql_db_sync_task_output_table_level_response.dart';
import 'migrate_sync_complete_command_properties_response.dart';
import 'odata_error_response.dart';

/// Properties for the task that migrates on-prem SQL Server databases to Azure SQL Database for online migrations
class const MigrateSqlServerSqlDbSyncTaskPropertiesResponse({
  /// Key value pairs of client data to attach meta data information to task
  final pulumi.Input<Map<String, String>?>? clientData,

  /// Array of command properties.
  required final pulumi.Input<List<dynamic>> commands,

  /// Array of errors. This is ignored if submitted.
  required final pulumi.Input<List<ODataErrorResponse>> errors,

  /// Task input
  final pulumi.Input<MigrateSqlServerSqlDbSyncTaskInputResponse?>? input,

  /// Task output. This is ignored if submitted.
  required final pulumi.Input<List<dynamic>> output,

  /// The state of the task. This is ignored if submitted.
  required final pulumi.Input<String> state,

  /// Task type.
  /// Expected value is 'Migrate.SqlServer.AzureSqlDb.Sync'.
  required final pulumi.Input<String> taskType,
}) {
  /// Typed view of [commands].
  pulumi.Output<
    List<MigrateSqlServerSqlDbSyncTaskPropertiesResponseCommandsUnion>
  >
  get commandsValue =>
      commands.toOutput().apply<
        List<MigrateSqlServerSqlDbSyncTaskPropertiesResponseCommandsUnion>
      >(
        (items) =>
            pulumi.decodeList<
              MigrateSqlServerSqlDbSyncTaskPropertiesResponseCommandsUnion
            >(
              items,
              MigrateSqlServerSqlDbSyncTaskPropertiesResponseCommandsUnion
                  .fromValue,
            ),
      );

  /// Typed view of [output].
  pulumi.Output<
    List<MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnion>
  >
  get outputValue => output
      .toOutput()
      .apply<List<MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnion>>(
        (items) =>
            pulumi.decodeList<
              MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnion
            >(
              items,
              MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnion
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
            MigrateSqlServerSqlDbSyncTaskInputResponse,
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
        MigrateSqlServerSqlDbSyncTaskInputResponse.fromMap,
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
sealed class MigrateSqlServerSqlDbSyncTaskPropertiesResponseCommandsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MigrateSqlServerSqlDbSyncTaskPropertiesResponseCommandsUnion item => item,
    MigrateMISyncCompleteCommandPropertiesResponse item =>
      MigrateSqlServerSqlDbSyncTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        item,
      ),
    MigrateSyncCompleteCommandPropertiesResponse item =>
      MigrateSqlServerSqlDbSyncTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MigrateSqlServerSqlDbSyncTaskPropertiesResponseCommandsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid MigrateSqlServerSqlDbSyncTaskPropertiesResponseCommandsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['commandType']) {
    'Migrate.SqlServer.AzureDbSqlMi.Complete' =>
      MigrateSqlServerSqlDbSyncTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        MigrateMISyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    'Migrate.Sync.Complete.Database' =>
      MigrateSqlServerSqlDbSyncTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        MigrateSyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown MigrateSqlServerSqlDbSyncTaskPropertiesResponseCommandsUnion discriminator',
    ),
  };
}

final class const MigrateSqlServerSqlDbSyncTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
  final MigrateMISyncCompleteCommandPropertiesResponse value,
) extends MigrateSqlServerSqlDbSyncTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.SqlServer.AzureDbSqlMi.Complete',
    ...value.toMap(),
  };
}

final class const MigrateSqlServerSqlDbSyncTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
  final MigrateSyncCompleteCommandPropertiesResponse value,
) extends MigrateSqlServerSqlDbSyncTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.Sync.Complete.Database',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'resultType' wire property.
sealed class MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnion item => item,
    MigrateSqlServerSqlDbSyncTaskOutputDatabaseErrorResponse item =>
      MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbSyncTaskOutputDatabaseErrorResponse(
        item,
      ),
    MigrateSqlServerSqlDbSyncTaskOutputDatabaseLevelResponse item =>
      MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbSyncTaskOutputDatabaseLevelResponse(
        item,
      ),
    MigrateSqlServerSqlDbSyncTaskOutputErrorResponse item =>
      MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbSyncTaskOutputErrorResponse(
        item,
      ),
    MigrateSqlServerSqlDbSyncTaskOutputMigrationLevelResponse item =>
      MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbSyncTaskOutputMigrationLevelResponse(
        item,
      ),
    MigrateSqlServerSqlDbSyncTaskOutputTableLevelResponse item =>
      MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbSyncTaskOutputTableLevelResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['resultType']) {
    'DatabaseLevelErrorOutput' =>
      MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbSyncTaskOutputDatabaseErrorResponse(
        MigrateSqlServerSqlDbSyncTaskOutputDatabaseErrorResponse.fromMap(map),
      ),
    'DatabaseLevelOutput' =>
      MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbSyncTaskOutputDatabaseLevelResponse(
        MigrateSqlServerSqlDbSyncTaskOutputDatabaseLevelResponse.fromMap(map),
      ),
    'ErrorOutput' =>
      MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbSyncTaskOutputErrorResponse(
        MigrateSqlServerSqlDbSyncTaskOutputErrorResponse.fromMap(map),
      ),
    'MigrationLevelOutput' =>
      MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbSyncTaskOutputMigrationLevelResponse(
        MigrateSqlServerSqlDbSyncTaskOutputMigrationLevelResponse.fromMap(map),
      ),
    'TableLevelOutput' =>
      MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbSyncTaskOutputTableLevelResponse(
        MigrateSqlServerSqlDbSyncTaskOutputTableLevelResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnion discriminator',
    ),
  };
}

final class const MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbSyncTaskOutputDatabaseErrorResponse(
  final MigrateSqlServerSqlDbSyncTaskOutputDatabaseErrorResponse value,
) extends MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'DatabaseLevelErrorOutput',
    ...value.toMap(),
  };
}

final class const MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbSyncTaskOutputDatabaseLevelResponse(
  final MigrateSqlServerSqlDbSyncTaskOutputDatabaseLevelResponse value,
) extends MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'DatabaseLevelOutput',
    ...value.toMap(),
  };
}

final class const MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbSyncTaskOutputErrorResponse(
  final MigrateSqlServerSqlDbSyncTaskOutputErrorResponse value,
) extends MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'ErrorOutput',
    ...value.toMap(),
  };
}

final class const MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbSyncTaskOutputMigrationLevelResponse(
  final MigrateSqlServerSqlDbSyncTaskOutputMigrationLevelResponse value,
) extends MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'MigrationLevelOutput',
    ...value.toMap(),
  };
}

final class const MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbSyncTaskOutputTableLevelResponse(
  final MigrateSqlServerSqlDbSyncTaskOutputTableLevelResponse value,
) extends MigrateSqlServerSqlDbSyncTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'TableLevelOutput',
    ...value.toMap(),
  };
}
