import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_misync_complete_command_properties_response.dart';
import 'migrate_sql_server_sql_db_task_input_response.dart';
import 'migrate_sql_server_sql_db_task_output_database_level_response.dart';
import 'migrate_sql_server_sql_db_task_output_database_level_validation_result_response.dart';
import 'migrate_sql_server_sql_db_task_output_error_response.dart';
import 'migrate_sql_server_sql_db_task_output_migration_level_response.dart';
import 'migrate_sql_server_sql_db_task_output_table_level_response.dart';
import 'migrate_sql_server_sql_db_task_output_validation_result_response.dart';
import 'migrate_sync_complete_command_properties_response.dart';
import 'odata_error_response.dart';

/// Properties for the task that migrates on-prem SQL Server databases to Azure SQL Database
class const MigrateSqlServerSqlDbTaskPropertiesResponse({
  /// Key value pairs of client data to attach meta data information to task
  final pulumi.Input<Map<String, String>?>? clientData,

  /// Array of command properties.
  required final pulumi.Input<List<dynamic>> commands,

  /// DateTime in UTC when the task was created
  final pulumi.Input<String?>? createdOn,

  /// Array of errors. This is ignored if submitted.
  required final pulumi.Input<List<ODataErrorResponse>> errors,

  /// Task input
  final pulumi.Input<MigrateSqlServerSqlDbTaskInputResponse?>? input,

  /// whether the task can be cloned or not
  final pulumi.Input<bool?>? isCloneable,

  /// Task output. This is ignored if submitted.
  required final pulumi.Input<List<dynamic>> output,

  /// The state of the task. This is ignored if submitted.
  required final pulumi.Input<String> state,

  /// task id
  final pulumi.Input<String?>? taskId,

  /// Task type.
  /// Expected value is 'Migrate.SqlServer.SqlDb'.
  required final pulumi.Input<String> taskType,
}) {
  /// Typed view of [commands].
  pulumi.Output<List<MigrateSqlServerSqlDbTaskPropertiesResponseCommandsUnion>>
  get commandsValue => commands
      .toOutput()
      .apply<List<MigrateSqlServerSqlDbTaskPropertiesResponseCommandsUnion>>(
        (items) =>
            pulumi.decodeList<
              MigrateSqlServerSqlDbTaskPropertiesResponseCommandsUnion
            >(
              items,
              MigrateSqlServerSqlDbTaskPropertiesResponseCommandsUnion
                  .fromValue,
            ),
      );

  /// Typed view of [output].
  pulumi.Output<List<MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnion>>
  get outputValue => output
      .toOutput()
      .apply<List<MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnion>>(
        (items) => pulumi
            .decodeList<MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnion>(
              items,
              MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnion.fromValue,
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
            MigrateSqlServerSqlDbTaskInputResponse,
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
        MigrateSqlServerSqlDbTaskInputResponse.fromMap,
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
sealed class MigrateSqlServerSqlDbTaskPropertiesResponseCommandsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MigrateSqlServerSqlDbTaskPropertiesResponseCommandsUnion item => item,
    MigrateMISyncCompleteCommandPropertiesResponse item =>
      MigrateSqlServerSqlDbTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        item,
      ),
    MigrateSyncCompleteCommandPropertiesResponse item =>
      MigrateSqlServerSqlDbTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MigrateSqlServerSqlDbTaskPropertiesResponseCommandsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid MigrateSqlServerSqlDbTaskPropertiesResponseCommandsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['commandType']) {
    'Migrate.SqlServer.AzureDbSqlMi.Complete' =>
      MigrateSqlServerSqlDbTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        MigrateMISyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    'Migrate.Sync.Complete.Database' =>
      MigrateSqlServerSqlDbTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        MigrateSyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown MigrateSqlServerSqlDbTaskPropertiesResponseCommandsUnion discriminator',
    ),
  };
}

final class const MigrateSqlServerSqlDbTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
  final MigrateMISyncCompleteCommandPropertiesResponse value,
) extends MigrateSqlServerSqlDbTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.SqlServer.AzureDbSqlMi.Complete',
    ...value.toMap(),
  };
}

final class const MigrateSqlServerSqlDbTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
  final MigrateSyncCompleteCommandPropertiesResponse value,
) extends MigrateSqlServerSqlDbTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.Sync.Complete.Database',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'resultType' wire property.
sealed class MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnion item => item,
    MigrateSqlServerSqlDbTaskOutputDatabaseLevelResponse item =>
      MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbTaskOutputDatabaseLevelResponse(
        item,
      ),
    MigrateSqlServerSqlDbTaskOutputErrorResponse item =>
      MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbTaskOutputErrorResponse(
        item,
      ),
    MigrateSqlServerSqlDbTaskOutputDatabaseLevelValidationResultResponse item =>
      MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbTaskOutputDatabaseLevelValidationResultResponse(
        item,
      ),
    MigrateSqlServerSqlDbTaskOutputMigrationLevelResponse item =>
      MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbTaskOutputMigrationLevelResponse(
        item,
      ),
    MigrateSqlServerSqlDbTaskOutputValidationResultResponse item =>
      MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbTaskOutputValidationResultResponse(
        item,
      ),
    MigrateSqlServerSqlDbTaskOutputTableLevelResponse item =>
      MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbTaskOutputTableLevelResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['resultType']) {
    'DatabaseLevelOutput' =>
      MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbTaskOutputDatabaseLevelResponse(
        MigrateSqlServerSqlDbTaskOutputDatabaseLevelResponse.fromMap(map),
      ),
    'ErrorOutput' =>
      MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbTaskOutputErrorResponse(
        MigrateSqlServerSqlDbTaskOutputErrorResponse.fromMap(map),
      ),
    'MigrationDatabaseLevelValidationOutput' =>
      MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbTaskOutputDatabaseLevelValidationResultResponse(
        MigrateSqlServerSqlDbTaskOutputDatabaseLevelValidationResultResponse.fromMap(
          map,
        ),
      ),
    'MigrationLevelOutput' =>
      MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbTaskOutputMigrationLevelResponse(
        MigrateSqlServerSqlDbTaskOutputMigrationLevelResponse.fromMap(map),
      ),
    'MigrationValidationOutput' =>
      MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbTaskOutputValidationResultResponse(
        MigrateSqlServerSqlDbTaskOutputValidationResultResponse.fromMap(map),
      ),
    'TableLevelOutput' =>
      MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbTaskOutputTableLevelResponse(
        MigrateSqlServerSqlDbTaskOutputTableLevelResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnion discriminator',
    ),
  };
}

final class const MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbTaskOutputDatabaseLevelResponse(
  final MigrateSqlServerSqlDbTaskOutputDatabaseLevelResponse value,
) extends MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'DatabaseLevelOutput',
    ...value.toMap(),
  };
}

final class const MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbTaskOutputErrorResponse(
  final MigrateSqlServerSqlDbTaskOutputErrorResponse value,
) extends MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'ErrorOutput',
    ...value.toMap(),
  };
}

final class const MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbTaskOutputDatabaseLevelValidationResultResponse(
  final MigrateSqlServerSqlDbTaskOutputDatabaseLevelValidationResultResponse
  value,
) extends MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'MigrationDatabaseLevelValidationOutput',
    ...value.toMap(),
  };
}

final class const MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbTaskOutputMigrationLevelResponse(
  final MigrateSqlServerSqlDbTaskOutputMigrationLevelResponse value,
) extends MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'MigrationLevelOutput',
    ...value.toMap(),
  };
}

final class const MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbTaskOutputValidationResultResponse(
  final MigrateSqlServerSqlDbTaskOutputValidationResultResponse value,
) extends MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'MigrationValidationOutput',
    ...value.toMap(),
  };
}

final class const MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlDbTaskOutputTableLevelResponse(
  final MigrateSqlServerSqlDbTaskOutputTableLevelResponse value,
) extends MigrateSqlServerSqlDbTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'TableLevelOutput',
    ...value.toMap(),
  };
}
