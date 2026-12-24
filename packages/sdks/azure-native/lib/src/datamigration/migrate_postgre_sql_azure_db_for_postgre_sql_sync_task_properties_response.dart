import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_misync_complete_command_properties_response.dart';
import 'migrate_postgre_sql_azure_db_for_postgre_sql_sync_task_input_response.dart';
import 'migrate_postgre_sql_azure_db_for_postgre_sql_sync_task_output_database_error_response.dart';
import 'migrate_postgre_sql_azure_db_for_postgre_sql_sync_task_output_database_level_response.dart';
import 'migrate_postgre_sql_azure_db_for_postgre_sql_sync_task_output_error_response.dart';
import 'migrate_postgre_sql_azure_db_for_postgre_sql_sync_task_output_migration_level_response.dart';
import 'migrate_postgre_sql_azure_db_for_postgre_sql_sync_task_output_table_level_response.dart';
import 'migrate_sync_complete_command_properties_response.dart';
import 'odata_error_response.dart';

/// Properties for the task that migrates PostgreSQL databases to Azure Database for PostgreSQL for online migrations
class const MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponse({
  /// Key value pairs of client data to attach meta data information to task
  final pulumi.Input<Map<String, String>?>? clientData,

  /// Array of command properties.
  required final pulumi.Input<List<dynamic>> commands,

  /// DateTime in UTC when the task was created
  final pulumi.Input<String?>? createdOn,

  /// Array of errors. This is ignored if submitted.
  required final pulumi.Input<List<ODataErrorResponse>> errors,

  /// Task input
  final pulumi.Input<
    MigratePostgreSqlAzureDbForPostgreSqlSyncTaskInputResponse?
  >?
  input,

  /// whether the task can be cloned or not
  final pulumi.Input<bool?>? isCloneable,

  /// Task output. This is ignored if submitted.
  required final pulumi.Input<List<dynamic>> output,

  /// The state of the task. This is ignored if submitted.
  required final pulumi.Input<String> state,

  /// task id
  final pulumi.Input<String?>? taskId,

  /// Task type.
  /// Expected value is 'Migrate.PostgreSql.AzureDbForPostgreSql.SyncV2'.
  required final pulumi.Input<String> taskType,
}) {
  /// Typed view of [commands].
  pulumi.Output<
    List<
      MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion
    >
  >
  get commandsValue =>
      commands.toOutput().apply<
        List<
          MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion
        >
      >(
        (items) =>
            pulumi.decodeList<
              MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion
            >(
              items,
              MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion
                  .fromValue,
            ),
      );

  /// Typed view of [output].
  pulumi.Output<
    List<
      MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnion
    >
  >
  get outputValue =>
      output.toOutput().apply<
        List<
          MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnion
        >
      >(
        (items) =>
            pulumi.decodeList<
              MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnion
            >(
              items,
              MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnion
                  .fromValue,
            ),
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientData': ?clientData,
      'commands': commands,
      'createdOn': ?createdOn,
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
            MigratePostgreSqlAzureDbForPostgreSqlSyncTaskInputResponse,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'isCloneable': ?isCloneable,
      'output': output,
      'state': state,
      'taskId': ?taskId,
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
      createdOn: pulumi.decodeOptionalInput(
        map['createdOn'],
        pulumi.decodeString,
      ),
      errors: pulumi.decodeInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(value, ODataErrorResponse.fromMap),
      ),
      input: pulumi.decodeOptionalObjectInput(
        map['input'],
        MigratePostgreSqlAzureDbForPostgreSqlSyncTaskInputResponse.fromMap,
      ),
      isCloneable: pulumi.decodeOptionalInput(
        map['isCloneable'],
        pulumi.decodeBool,
      ),
      output: pulumi.decodeInput(
        map['output'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      taskId: pulumi.decodeOptionalInput(map['taskId'], pulumi.decodeString),
      taskType: pulumi.decodeInput(map['taskType'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'commandType' wire property.
sealed class MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion
    item =>
      item,
    MigrateMISyncCompleteCommandPropertiesResponse item =>
      MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        item,
      ),
    MigrateSyncCompleteCommandPropertiesResponse item =>
      MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['commandType']) {
    'Migrate.SqlServer.AzureDbSqlMi.Complete' =>
      MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        MigrateMISyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    'Migrate.Sync.Complete.Database' =>
      MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        MigrateSyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion discriminator',
    ),
  };
}

final class const MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
  final MigrateMISyncCompleteCommandPropertiesResponse value,
) extends
    MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.SqlServer.AzureDbSqlMi.Complete',
    ...value.toMap(),
  };
}

final class const MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
  final MigrateSyncCompleteCommandPropertiesResponse value,
) extends
    MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.Sync.Complete.Database',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'resultType' wire property.
sealed class MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnion
    item =>
      item,
    MigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputDatabaseErrorResponse
    item =>
      MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputDatabaseErrorResponse(
        item,
      ),
    MigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputDatabaseLevelResponse
    item =>
      MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputDatabaseLevelResponse(
        item,
      ),
    MigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputErrorResponse item =>
      MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputErrorResponse(
        item,
      ),
    MigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputMigrationLevelResponse
    item =>
      MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputMigrationLevelResponse(
        item,
      ),
    MigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputTableLevelResponse
    item =>
      MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputTableLevelResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['resultType']) {
    'DatabaseLevelErrorOutput' =>
      MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputDatabaseErrorResponse(
        MigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputDatabaseErrorResponse.fromMap(
          map,
        ),
      ),
    'DatabaseLevelOutput' =>
      MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputDatabaseLevelResponse(
        MigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputDatabaseLevelResponse.fromMap(
          map,
        ),
      ),
    'ErrorOutput' =>
      MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputErrorResponse(
        MigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputErrorResponse.fromMap(
          map,
        ),
      ),
    'MigrationLevelOutput' =>
      MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputMigrationLevelResponse(
        MigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputMigrationLevelResponse.fromMap(
          map,
        ),
      ),
    'TableLevelOutput' =>
      MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputTableLevelResponse(
        MigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputTableLevelResponse.fromMap(
          map,
        ),
      ),
    _ => throw FormatException(
      'Unknown MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnion discriminator',
    ),
  };
}

final class const MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputDatabaseErrorResponse(
  final MigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputDatabaseErrorResponse
  value,
) extends
    MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'DatabaseLevelErrorOutput',
    ...value.toMap(),
  };
}

final class const MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputDatabaseLevelResponse(
  final MigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputDatabaseLevelResponse
  value,
) extends
    MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'DatabaseLevelOutput',
    ...value.toMap(),
  };
}

final class const MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputErrorResponse(
  final MigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputErrorResponse value,
) extends
    MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'ErrorOutput',
    ...value.toMap(),
  };
}

final class const MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputMigrationLevelResponse(
  final MigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputMigrationLevelResponse
  value,
) extends
    MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'MigrationLevelOutput',
    ...value.toMap(),
  };
}

final class const MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnionAsMigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputTableLevelResponse(
  final MigratePostgreSqlAzureDbForPostgreSqlSyncTaskOutputTableLevelResponse
  value,
) extends
    MigratePostgreSqlAzureDbForPostgreSqlSyncTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'TableLevelOutput',
    ...value.toMap(),
  };
}
