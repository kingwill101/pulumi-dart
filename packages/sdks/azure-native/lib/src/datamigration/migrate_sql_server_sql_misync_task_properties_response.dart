import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_misync_complete_command_properties_response.dart';
import 'migrate_sql_server_sql_misync_task_input_response.dart';
import 'migrate_sql_server_sql_misync_task_output_database_level_response.dart';
import 'migrate_sql_server_sql_misync_task_output_error_response.dart';
import 'migrate_sql_server_sql_misync_task_output_migration_level_response.dart';
import 'migrate_sync_complete_command_properties_response.dart';
import 'odata_error_response.dart';

/// Properties for task that migrates SQL Server databases to Azure SQL Database Managed Instance sync scenario
class const MigrateSqlServerSqlMISyncTaskPropertiesResponse({
  /// Key value pairs of client data to attach meta data information to task
  final pulumi.Input<Map<String, String>?>? clientData,

  /// Array of command properties.
  required final pulumi.Input<List<dynamic>> commands,

  /// DateTime in UTC when the task was created
  final pulumi.Input<String?>? createdOn,

  /// Array of errors. This is ignored if submitted.
  required final pulumi.Input<List<ODataErrorResponse>> errors,

  /// Task input
  final pulumi.Input<MigrateSqlServerSqlMISyncTaskInputResponse?>? input,

  /// Task output. This is ignored if submitted.
  required final pulumi.Input<List<dynamic>> output,

  /// The state of the task. This is ignored if submitted.
  required final pulumi.Input<String> state,

  /// Task type.
  /// Expected value is 'Migrate.SqlServer.AzureSqlDbMI.Sync.LRS'.
  required final pulumi.Input<String> taskType,
}) {
  /// Typed view of [commands].
  pulumi.Output<
    List<MigrateSqlServerSqlMISyncTaskPropertiesResponseCommandsUnion>
  >
  get commandsValue =>
      commands.toOutput().apply<
        List<MigrateSqlServerSqlMISyncTaskPropertiesResponseCommandsUnion>
      >(
        (items) =>
            pulumi.decodeList<
              MigrateSqlServerSqlMISyncTaskPropertiesResponseCommandsUnion
            >(
              items,
              MigrateSqlServerSqlMISyncTaskPropertiesResponseCommandsUnion
                  .fromValue,
            ),
      );

  /// Typed view of [output].
  pulumi.Output<
    List<MigrateSqlServerSqlMISyncTaskPropertiesResponseOutputUnion>
  >
  get outputValue => output
      .toOutput()
      .apply<List<MigrateSqlServerSqlMISyncTaskPropertiesResponseOutputUnion>>(
        (items) =>
            pulumi.decodeList<
              MigrateSqlServerSqlMISyncTaskPropertiesResponseOutputUnion
            >(
              items,
              MigrateSqlServerSqlMISyncTaskPropertiesResponseOutputUnion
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
            MigrateSqlServerSqlMISyncTaskInputResponse,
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
        MigrateSqlServerSqlMISyncTaskInputResponse.fromMap,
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
sealed class MigrateSqlServerSqlMISyncTaskPropertiesResponseCommandsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MigrateSqlServerSqlMISyncTaskPropertiesResponseCommandsUnion item => item,
    MigrateMISyncCompleteCommandPropertiesResponse item =>
      MigrateSqlServerSqlMISyncTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        item,
      ),
    MigrateSyncCompleteCommandPropertiesResponse item =>
      MigrateSqlServerSqlMISyncTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MigrateSqlServerSqlMISyncTaskPropertiesResponseCommandsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid MigrateSqlServerSqlMISyncTaskPropertiesResponseCommandsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['commandType']) {
    'Migrate.SqlServer.AzureDbSqlMi.Complete' =>
      MigrateSqlServerSqlMISyncTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        MigrateMISyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    'Migrate.Sync.Complete.Database' =>
      MigrateSqlServerSqlMISyncTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        MigrateSyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown MigrateSqlServerSqlMISyncTaskPropertiesResponseCommandsUnion discriminator',
    ),
  };
}

final class const MigrateSqlServerSqlMISyncTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
  final MigrateMISyncCompleteCommandPropertiesResponse value,
) extends MigrateSqlServerSqlMISyncTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.SqlServer.AzureDbSqlMi.Complete',
    ...value.toMap(),
  };
}

final class const MigrateSqlServerSqlMISyncTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
  final MigrateSyncCompleteCommandPropertiesResponse value,
) extends MigrateSqlServerSqlMISyncTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.Sync.Complete.Database',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'resultType' wire property.
sealed class MigrateSqlServerSqlMISyncTaskPropertiesResponseOutputUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MigrateSqlServerSqlMISyncTaskPropertiesResponseOutputUnion item => item,
    MigrateSqlServerSqlMISyncTaskOutputDatabaseLevelResponse item =>
      MigrateSqlServerSqlMISyncTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlMISyncTaskOutputDatabaseLevelResponse(
        item,
      ),
    MigrateSqlServerSqlMISyncTaskOutputErrorResponse item =>
      MigrateSqlServerSqlMISyncTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlMISyncTaskOutputErrorResponse(
        item,
      ),
    MigrateSqlServerSqlMISyncTaskOutputMigrationLevelResponse item =>
      MigrateSqlServerSqlMISyncTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlMISyncTaskOutputMigrationLevelResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MigrateSqlServerSqlMISyncTaskPropertiesResponseOutputUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid MigrateSqlServerSqlMISyncTaskPropertiesResponseOutputUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['resultType']) {
    'DatabaseLevelOutput' =>
      MigrateSqlServerSqlMISyncTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlMISyncTaskOutputDatabaseLevelResponse(
        MigrateSqlServerSqlMISyncTaskOutputDatabaseLevelResponse.fromMap(map),
      ),
    'ErrorOutput' =>
      MigrateSqlServerSqlMISyncTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlMISyncTaskOutputErrorResponse(
        MigrateSqlServerSqlMISyncTaskOutputErrorResponse.fromMap(map),
      ),
    'MigrationLevelOutput' =>
      MigrateSqlServerSqlMISyncTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlMISyncTaskOutputMigrationLevelResponse(
        MigrateSqlServerSqlMISyncTaskOutputMigrationLevelResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown MigrateSqlServerSqlMISyncTaskPropertiesResponseOutputUnion discriminator',
    ),
  };
}

final class const MigrateSqlServerSqlMISyncTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlMISyncTaskOutputDatabaseLevelResponse(
  final MigrateSqlServerSqlMISyncTaskOutputDatabaseLevelResponse value,
) extends MigrateSqlServerSqlMISyncTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'DatabaseLevelOutput',
    ...value.toMap(),
  };
}

final class const MigrateSqlServerSqlMISyncTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlMISyncTaskOutputErrorResponse(
  final MigrateSqlServerSqlMISyncTaskOutputErrorResponse value,
) extends MigrateSqlServerSqlMISyncTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'ErrorOutput',
    ...value.toMap(),
  };
}

final class const MigrateSqlServerSqlMISyncTaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlMISyncTaskOutputMigrationLevelResponse(
  final MigrateSqlServerSqlMISyncTaskOutputMigrationLevelResponse value,
) extends MigrateSqlServerSqlMISyncTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'MigrationLevelOutput',
    ...value.toMap(),
  };
}
