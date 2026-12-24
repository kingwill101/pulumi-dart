import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_misync_complete_command_properties_response.dart';
import 'migrate_my_sql_azure_db_for_my_sql_sync_task_input_response.dart';
import 'migrate_my_sql_azure_db_for_my_sql_sync_task_output_database_error_response.dart';
import 'migrate_my_sql_azure_db_for_my_sql_sync_task_output_database_level_response.dart';
import 'migrate_my_sql_azure_db_for_my_sql_sync_task_output_error_response.dart';
import 'migrate_my_sql_azure_db_for_my_sql_sync_task_output_migration_level_response.dart';
import 'migrate_my_sql_azure_db_for_my_sql_sync_task_output_table_level_response.dart';
import 'migrate_sync_complete_command_properties_response.dart';
import 'odata_error_response.dart';

/// Properties for the task that migrates MySQL databases to Azure Database for MySQL for online migrations
class const MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponse({
  /// Key value pairs of client data to attach meta data information to task
  final pulumi.Input<Map<String, String>?>? clientData,

  /// Array of command properties.
  required final pulumi.Input<List<dynamic>> commands,

  /// Array of errors. This is ignored if submitted.
  required final pulumi.Input<List<ODataErrorResponse>> errors,

  /// Task input
  final pulumi.Input<MigrateMySqlAzureDbForMySqlSyncTaskInputResponse?>? input,

  /// Task output. This is ignored if submitted.
  required final pulumi.Input<List<dynamic>> output,

  /// The state of the task. This is ignored if submitted.
  required final pulumi.Input<String> state,

  /// Task type.
  /// Expected value is 'Migrate.MySql.AzureDbForMySql.Sync'.
  required final pulumi.Input<String> taskType,
}) {
  /// Typed view of [commands].
  pulumi.Output<
    List<MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseCommandsUnion>
  >
  get commandsValue =>
      commands.toOutput().apply<
        List<MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseCommandsUnion>
      >(
        (items) =>
            pulumi.decodeList<
              MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseCommandsUnion
            >(
              items,
              MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseCommandsUnion
                  .fromValue,
            ),
      );

  /// Typed view of [output].
  pulumi.Output<
    List<MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnion>
  >
  get outputValue =>
      output.toOutput().apply<
        List<MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnion>
      >(
        (items) =>
            pulumi.decodeList<
              MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnion
            >(
              items,
              MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnion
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
            MigrateMySqlAzureDbForMySqlSyncTaskInputResponse,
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
        MigrateMySqlAzureDbForMySqlSyncTaskInputResponse.fromMap,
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
sealed class MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseCommandsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseCommandsUnion item =>
      item,
    MigrateMISyncCompleteCommandPropertiesResponse item =>
      MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        item,
      ),
    MigrateSyncCompleteCommandPropertiesResponse item =>
      MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseCommandsUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseCommandsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['commandType']) {
    'Migrate.SqlServer.AzureDbSqlMi.Complete' =>
      MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        MigrateMISyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    'Migrate.Sync.Complete.Database' =>
      MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        MigrateSyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseCommandsUnion discriminator',
    ),
  };
}

final class const MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
  final MigrateMISyncCompleteCommandPropertiesResponse value,
) extends MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.SqlServer.AzureDbSqlMi.Complete',
    ...value.toMap(),
  };
}

final class const MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
  final MigrateSyncCompleteCommandPropertiesResponse value,
) extends MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.Sync.Complete.Database',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'resultType' wire property.
sealed class MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnion item =>
      item,
    MigrateMySqlAzureDbForMySqlSyncTaskOutputDatabaseErrorResponse item =>
      MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnionAsMigrateMySqlAzureDbForMySqlSyncTaskOutputDatabaseErrorResponse(
        item,
      ),
    MigrateMySqlAzureDbForMySqlSyncTaskOutputDatabaseLevelResponse item =>
      MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnionAsMigrateMySqlAzureDbForMySqlSyncTaskOutputDatabaseLevelResponse(
        item,
      ),
    MigrateMySqlAzureDbForMySqlSyncTaskOutputErrorResponse item =>
      MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnionAsMigrateMySqlAzureDbForMySqlSyncTaskOutputErrorResponse(
        item,
      ),
    MigrateMySqlAzureDbForMySqlSyncTaskOutputMigrationLevelResponse item =>
      MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnionAsMigrateMySqlAzureDbForMySqlSyncTaskOutputMigrationLevelResponse(
        item,
      ),
    MigrateMySqlAzureDbForMySqlSyncTaskOutputTableLevelResponse item =>
      MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnionAsMigrateMySqlAzureDbForMySqlSyncTaskOutputTableLevelResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['resultType']) {
    'DatabaseLevelErrorOutput' =>
      MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnionAsMigrateMySqlAzureDbForMySqlSyncTaskOutputDatabaseErrorResponse(
        MigrateMySqlAzureDbForMySqlSyncTaskOutputDatabaseErrorResponse.fromMap(
          map,
        ),
      ),
    'DatabaseLevelOutput' =>
      MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnionAsMigrateMySqlAzureDbForMySqlSyncTaskOutputDatabaseLevelResponse(
        MigrateMySqlAzureDbForMySqlSyncTaskOutputDatabaseLevelResponse.fromMap(
          map,
        ),
      ),
    'ErrorOutput' =>
      MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnionAsMigrateMySqlAzureDbForMySqlSyncTaskOutputErrorResponse(
        MigrateMySqlAzureDbForMySqlSyncTaskOutputErrorResponse.fromMap(map),
      ),
    'MigrationLevelOutput' =>
      MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnionAsMigrateMySqlAzureDbForMySqlSyncTaskOutputMigrationLevelResponse(
        MigrateMySqlAzureDbForMySqlSyncTaskOutputMigrationLevelResponse.fromMap(
          map,
        ),
      ),
    'TableLevelOutput' =>
      MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnionAsMigrateMySqlAzureDbForMySqlSyncTaskOutputTableLevelResponse(
        MigrateMySqlAzureDbForMySqlSyncTaskOutputTableLevelResponse.fromMap(
          map,
        ),
      ),
    _ => throw FormatException(
      'Unknown MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnion discriminator',
    ),
  };
}

final class const MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnionAsMigrateMySqlAzureDbForMySqlSyncTaskOutputDatabaseErrorResponse(
  final MigrateMySqlAzureDbForMySqlSyncTaskOutputDatabaseErrorResponse value,
) extends MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'DatabaseLevelErrorOutput',
    ...value.toMap(),
  };
}

final class const MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnionAsMigrateMySqlAzureDbForMySqlSyncTaskOutputDatabaseLevelResponse(
  final MigrateMySqlAzureDbForMySqlSyncTaskOutputDatabaseLevelResponse value,
) extends MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'DatabaseLevelOutput',
    ...value.toMap(),
  };
}

final class const MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnionAsMigrateMySqlAzureDbForMySqlSyncTaskOutputErrorResponse(
  final MigrateMySqlAzureDbForMySqlSyncTaskOutputErrorResponse value,
) extends MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'ErrorOutput',
    ...value.toMap(),
  };
}

final class const MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnionAsMigrateMySqlAzureDbForMySqlSyncTaskOutputMigrationLevelResponse(
  final MigrateMySqlAzureDbForMySqlSyncTaskOutputMigrationLevelResponse value,
) extends MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'MigrationLevelOutput',
    ...value.toMap(),
  };
}

final class const MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnionAsMigrateMySqlAzureDbForMySqlSyncTaskOutputTableLevelResponse(
  final MigrateMySqlAzureDbForMySqlSyncTaskOutputTableLevelResponse value,
) extends MigrateMySqlAzureDbForMySqlSyncTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'TableLevelOutput',
    ...value.toMap(),
  };
}
