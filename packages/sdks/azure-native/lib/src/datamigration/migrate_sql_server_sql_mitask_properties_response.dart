import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_misync_complete_command_properties_response.dart';
import 'migrate_sql_server_sql_mitask_input_response.dart';
import 'migrate_sql_server_sql_mitask_output_agent_job_level_response.dart';
import 'migrate_sql_server_sql_mitask_output_database_level_response.dart';
import 'migrate_sql_server_sql_mitask_output_error_response.dart';
import 'migrate_sql_server_sql_mitask_output_login_level_response.dart';
import 'migrate_sql_server_sql_mitask_output_migration_level_response.dart';
import 'migrate_sync_complete_command_properties_response.dart';
import 'odata_error_response.dart';

/// Properties for task that migrates SQL Server databases to Azure SQL Database Managed Instance
class const MigrateSqlServerSqlMITaskPropertiesResponse({
  /// Key value pairs of client data to attach meta data information to task
  final pulumi.Input<Map<String, String>?>? clientData,

  /// Array of command properties.
  required final pulumi.Input<List<dynamic>> commands,

  /// DateTime in UTC when the task was created
  final pulumi.Input<String?>? createdOn,

  /// Array of errors. This is ignored if submitted.
  required final pulumi.Input<List<ODataErrorResponse>> errors,

  /// Task input
  final pulumi.Input<MigrateSqlServerSqlMITaskInputResponse?>? input,

  /// whether the task can be cloned or not
  final pulumi.Input<bool?>? isCloneable,

  /// Task output. This is ignored if submitted.
  required final pulumi.Input<List<dynamic>> output,

  /// parent task id
  final pulumi.Input<String?>? parentTaskId,

  /// The state of the task. This is ignored if submitted.
  required final pulumi.Input<String> state,

  /// task id
  final pulumi.Input<String?>? taskId,

  /// Task type.
  /// Expected value is 'Migrate.SqlServer.AzureSqlDbMI'.
  required final pulumi.Input<String> taskType,
}) {
  /// Typed view of [commands].
  pulumi.Output<List<MigrateSqlServerSqlMITaskPropertiesResponseCommandsUnion>>
  get commandsValue => commands
      .toOutput()
      .apply<List<MigrateSqlServerSqlMITaskPropertiesResponseCommandsUnion>>(
        (items) =>
            pulumi.decodeList<
              MigrateSqlServerSqlMITaskPropertiesResponseCommandsUnion
            >(
              items,
              MigrateSqlServerSqlMITaskPropertiesResponseCommandsUnion
                  .fromValue,
            ),
      );

  /// Typed view of [output].
  pulumi.Output<List<MigrateSqlServerSqlMITaskPropertiesResponseOutputUnion>>
  get outputValue => output
      .toOutput()
      .apply<List<MigrateSqlServerSqlMITaskPropertiesResponseOutputUnion>>(
        (items) => pulumi
            .decodeList<MigrateSqlServerSqlMITaskPropertiesResponseOutputUnion>(
              items,
              MigrateSqlServerSqlMITaskPropertiesResponseOutputUnion.fromValue,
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
            MigrateSqlServerSqlMITaskInputResponse,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'isCloneable': ?isCloneable,
      'output': output,
      'parentTaskId': ?parentTaskId,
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
        MigrateSqlServerSqlMITaskInputResponse.fromMap,
      ),
      isCloneable: pulumi.decodeOptionalInput(
        map['isCloneable'],
        pulumi.decodeBool,
      ),
      output: pulumi.decodeInput(
        map['output'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      parentTaskId: pulumi.decodeOptionalInput(
        map['parentTaskId'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      taskId: pulumi.decodeOptionalInput(map['taskId'], pulumi.decodeString),
      taskType: pulumi.decodeInput(map['taskType'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'commandType' wire property.
sealed class MigrateSqlServerSqlMITaskPropertiesResponseCommandsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MigrateSqlServerSqlMITaskPropertiesResponseCommandsUnion item => item,
    MigrateMISyncCompleteCommandPropertiesResponse item =>
      MigrateSqlServerSqlMITaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        item,
      ),
    MigrateSyncCompleteCommandPropertiesResponse item =>
      MigrateSqlServerSqlMITaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MigrateSqlServerSqlMITaskPropertiesResponseCommandsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid MigrateSqlServerSqlMITaskPropertiesResponseCommandsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['commandType']) {
    'Migrate.SqlServer.AzureDbSqlMi.Complete' =>
      MigrateSqlServerSqlMITaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        MigrateMISyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    'Migrate.Sync.Complete.Database' =>
      MigrateSqlServerSqlMITaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        MigrateSyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown MigrateSqlServerSqlMITaskPropertiesResponseCommandsUnion discriminator',
    ),
  };
}

final class const MigrateSqlServerSqlMITaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
  final MigrateMISyncCompleteCommandPropertiesResponse value,
) extends MigrateSqlServerSqlMITaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.SqlServer.AzureDbSqlMi.Complete',
    ...value.toMap(),
  };
}

final class const MigrateSqlServerSqlMITaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
  final MigrateSyncCompleteCommandPropertiesResponse value,
) extends MigrateSqlServerSqlMITaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.Sync.Complete.Database',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'resultType' wire property.
sealed class MigrateSqlServerSqlMITaskPropertiesResponseOutputUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MigrateSqlServerSqlMITaskPropertiesResponseOutputUnion item => item,
    MigrateSqlServerSqlMITaskOutputAgentJobLevelResponse item =>
      MigrateSqlServerSqlMITaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlMITaskOutputAgentJobLevelResponse(
        item,
      ),
    MigrateSqlServerSqlMITaskOutputDatabaseLevelResponse item =>
      MigrateSqlServerSqlMITaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlMITaskOutputDatabaseLevelResponse(
        item,
      ),
    MigrateSqlServerSqlMITaskOutputErrorResponse item =>
      MigrateSqlServerSqlMITaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlMITaskOutputErrorResponse(
        item,
      ),
    MigrateSqlServerSqlMITaskOutputLoginLevelResponse item =>
      MigrateSqlServerSqlMITaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlMITaskOutputLoginLevelResponse(
        item,
      ),
    MigrateSqlServerSqlMITaskOutputMigrationLevelResponse item =>
      MigrateSqlServerSqlMITaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlMITaskOutputMigrationLevelResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MigrateSqlServerSqlMITaskPropertiesResponseOutputUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid MigrateSqlServerSqlMITaskPropertiesResponseOutputUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['resultType']) {
    'AgentJobLevelOutput' =>
      MigrateSqlServerSqlMITaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlMITaskOutputAgentJobLevelResponse(
        MigrateSqlServerSqlMITaskOutputAgentJobLevelResponse.fromMap(map),
      ),
    'DatabaseLevelOutput' =>
      MigrateSqlServerSqlMITaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlMITaskOutputDatabaseLevelResponse(
        MigrateSqlServerSqlMITaskOutputDatabaseLevelResponse.fromMap(map),
      ),
    'ErrorOutput' =>
      MigrateSqlServerSqlMITaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlMITaskOutputErrorResponse(
        MigrateSqlServerSqlMITaskOutputErrorResponse.fromMap(map),
      ),
    'LoginLevelOutput' =>
      MigrateSqlServerSqlMITaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlMITaskOutputLoginLevelResponse(
        MigrateSqlServerSqlMITaskOutputLoginLevelResponse.fromMap(map),
      ),
    'MigrationLevelOutput' =>
      MigrateSqlServerSqlMITaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlMITaskOutputMigrationLevelResponse(
        MigrateSqlServerSqlMITaskOutputMigrationLevelResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown MigrateSqlServerSqlMITaskPropertiesResponseOutputUnion discriminator',
    ),
  };
}

final class const MigrateSqlServerSqlMITaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlMITaskOutputAgentJobLevelResponse(
  final MigrateSqlServerSqlMITaskOutputAgentJobLevelResponse value,
) extends MigrateSqlServerSqlMITaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'AgentJobLevelOutput',
    ...value.toMap(),
  };
}

final class const MigrateSqlServerSqlMITaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlMITaskOutputDatabaseLevelResponse(
  final MigrateSqlServerSqlMITaskOutputDatabaseLevelResponse value,
) extends MigrateSqlServerSqlMITaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'DatabaseLevelOutput',
    ...value.toMap(),
  };
}

final class const MigrateSqlServerSqlMITaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlMITaskOutputErrorResponse(
  final MigrateSqlServerSqlMITaskOutputErrorResponse value,
) extends MigrateSqlServerSqlMITaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'ErrorOutput',
    ...value.toMap(),
  };
}

final class const MigrateSqlServerSqlMITaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlMITaskOutputLoginLevelResponse(
  final MigrateSqlServerSqlMITaskOutputLoginLevelResponse value,
) extends MigrateSqlServerSqlMITaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'LoginLevelOutput',
    ...value.toMap(),
  };
}

final class const MigrateSqlServerSqlMITaskPropertiesResponseOutputUnionAsMigrateSqlServerSqlMITaskOutputMigrationLevelResponse(
  final MigrateSqlServerSqlMITaskOutputMigrationLevelResponse value,
) extends MigrateSqlServerSqlMITaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'MigrationLevelOutput',
    ...value.toMap(),
  };
}
