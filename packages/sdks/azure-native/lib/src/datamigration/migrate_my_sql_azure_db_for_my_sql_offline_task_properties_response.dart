import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_misync_complete_command_properties_response.dart';
import 'migrate_my_sql_azure_db_for_my_sql_offline_task_input_response.dart';
import 'migrate_my_sql_azure_db_for_my_sql_offline_task_output_database_level_response.dart';
import 'migrate_my_sql_azure_db_for_my_sql_offline_task_output_error_response.dart';
import 'migrate_my_sql_azure_db_for_my_sql_offline_task_output_migration_level_response.dart';
import 'migrate_my_sql_azure_db_for_my_sql_offline_task_output_table_level_response.dart';
import 'migrate_sync_complete_command_properties_response.dart';
import 'odata_error_response.dart';

/// Properties for the task that migrates MySQL databases to Azure Database for MySQL for offline migrations
class const MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponse({
  /// Key value pairs of client data to attach meta data information to task
  final pulumi.Input<Map<String, String>?>? clientData,

  /// Array of command properties.
  required final pulumi.Input<List<dynamic>> commands,

  /// Array of errors. This is ignored if submitted.
  required final pulumi.Input<List<ODataErrorResponse>> errors,

  /// Task input
  final pulumi.Input<MigrateMySqlAzureDbForMySqlOfflineTaskInputResponse?>?
  input,

  /// whether the task can be cloned or not
  final pulumi.Input<bool?>? isCloneable,

  /// Task output. This is ignored if submitted.
  required final pulumi.Input<List<dynamic>> output,

  /// The state of the task. This is ignored if submitted.
  required final pulumi.Input<String> state,

  /// Task id
  final pulumi.Input<String?>? taskId,

  /// Task type.
  /// Expected value is 'Migrate.MySql.AzureDbForMySql'.
  required final pulumi.Input<String> taskType,
}) {
  /// Typed view of [commands].
  pulumi.Output<
    List<MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseCommandsUnion>
  >
  get commandsValue =>
      commands.toOutput().apply<
        List<
          MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseCommandsUnion
        >
      >(
        (items) =>
            pulumi.decodeList<
              MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseCommandsUnion
            >(
              items,
              MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseCommandsUnion
                  .fromValue,
            ),
      );

  /// Typed view of [output].
  pulumi.Output<
    List<MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseOutputUnion>
  >
  get outputValue =>
      output.toOutput().apply<
        List<
          MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseOutputUnion
        >
      >(
        (items) =>
            pulumi.decodeList<
              MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseOutputUnion
            >(
              items,
              MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseOutputUnion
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
            MigrateMySqlAzureDbForMySqlOfflineTaskInputResponse,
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
      errors: pulumi.decodeInput(
        map['errors'],
        (value) => pulumi.decodeObjectList(value, ODataErrorResponse.fromMap),
      ),
      input: pulumi.decodeOptionalObjectInput(
        map['input'],
        MigrateMySqlAzureDbForMySqlOfflineTaskInputResponse.fromMap,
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
sealed class MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseCommandsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseCommandsUnion
    item =>
      item,
    MigrateMISyncCompleteCommandPropertiesResponse item =>
      MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        item,
      ),
    MigrateSyncCompleteCommandPropertiesResponse item =>
      MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseCommandsUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseCommandsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['commandType']) {
    'Migrate.SqlServer.AzureDbSqlMi.Complete' =>
      MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        MigrateMISyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    'Migrate.Sync.Complete.Database' =>
      MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        MigrateSyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseCommandsUnion discriminator',
    ),
  };
}

final class const MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
  final MigrateMISyncCompleteCommandPropertiesResponse value,
) extends
    MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.SqlServer.AzureDbSqlMi.Complete',
    ...value.toMap(),
  };
}

final class const MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
  final MigrateSyncCompleteCommandPropertiesResponse value,
) extends
    MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.Sync.Complete.Database',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'resultType' wire property.
sealed class MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseOutputUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseOutputUnion item =>
      item,
    MigrateMySqlAzureDbForMySqlOfflineTaskOutputDatabaseLevelResponse item =>
      MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseOutputUnionAsMigrateMySqlAzureDbForMySqlOfflineTaskOutputDatabaseLevelResponse(
        item,
      ),
    MigrateMySqlAzureDbForMySqlOfflineTaskOutputErrorResponse item =>
      MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseOutputUnionAsMigrateMySqlAzureDbForMySqlOfflineTaskOutputErrorResponse(
        item,
      ),
    MigrateMySqlAzureDbForMySqlOfflineTaskOutputMigrationLevelResponse item =>
      MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseOutputUnionAsMigrateMySqlAzureDbForMySqlOfflineTaskOutputMigrationLevelResponse(
        item,
      ),
    MigrateMySqlAzureDbForMySqlOfflineTaskOutputTableLevelResponse item =>
      MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseOutputUnionAsMigrateMySqlAzureDbForMySqlOfflineTaskOutputTableLevelResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseOutputUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseOutputUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['resultType']) {
    'DatabaseLevelOutput' =>
      MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseOutputUnionAsMigrateMySqlAzureDbForMySqlOfflineTaskOutputDatabaseLevelResponse(
        MigrateMySqlAzureDbForMySqlOfflineTaskOutputDatabaseLevelResponse.fromMap(
          map,
        ),
      ),
    'ErrorOutput' =>
      MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseOutputUnionAsMigrateMySqlAzureDbForMySqlOfflineTaskOutputErrorResponse(
        MigrateMySqlAzureDbForMySqlOfflineTaskOutputErrorResponse.fromMap(map),
      ),
    'MigrationLevelOutput' =>
      MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseOutputUnionAsMigrateMySqlAzureDbForMySqlOfflineTaskOutputMigrationLevelResponse(
        MigrateMySqlAzureDbForMySqlOfflineTaskOutputMigrationLevelResponse.fromMap(
          map,
        ),
      ),
    'TableLevelOutput' =>
      MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseOutputUnionAsMigrateMySqlAzureDbForMySqlOfflineTaskOutputTableLevelResponse(
        MigrateMySqlAzureDbForMySqlOfflineTaskOutputTableLevelResponse.fromMap(
          map,
        ),
      ),
    _ => throw FormatException(
      'Unknown MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseOutputUnion discriminator',
    ),
  };
}

final class const MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseOutputUnionAsMigrateMySqlAzureDbForMySqlOfflineTaskOutputDatabaseLevelResponse(
  final MigrateMySqlAzureDbForMySqlOfflineTaskOutputDatabaseLevelResponse value,
) extends MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'DatabaseLevelOutput',
    ...value.toMap(),
  };
}

final class const MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseOutputUnionAsMigrateMySqlAzureDbForMySqlOfflineTaskOutputErrorResponse(
  final MigrateMySqlAzureDbForMySqlOfflineTaskOutputErrorResponse value,
) extends MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'ErrorOutput',
    ...value.toMap(),
  };
}

final class const MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseOutputUnionAsMigrateMySqlAzureDbForMySqlOfflineTaskOutputMigrationLevelResponse(
  final MigrateMySqlAzureDbForMySqlOfflineTaskOutputMigrationLevelResponse
  value,
) extends MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'MigrationLevelOutput',
    ...value.toMap(),
  };
}

final class const MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseOutputUnionAsMigrateMySqlAzureDbForMySqlOfflineTaskOutputTableLevelResponse(
  final MigrateMySqlAzureDbForMySqlOfflineTaskOutputTableLevelResponse value,
) extends MigrateMySqlAzureDbForMySqlOfflineTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'TableLevelOutput',
    ...value.toMap(),
  };
}
