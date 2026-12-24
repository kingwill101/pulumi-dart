import 'package:pulumi/pulumi.dart' as pulumi;

import 'connect_to_source_sql_server_task_input_response.dart';
import 'connect_to_source_sql_server_task_output_agent_job_level_response.dart';
import 'connect_to_source_sql_server_task_output_database_level_response.dart';
import 'connect_to_source_sql_server_task_output_login_level_response.dart';
import 'connect_to_source_sql_server_task_output_task_level_response.dart';
import 'migrate_misync_complete_command_properties_response.dart';
import 'migrate_sync_complete_command_properties_response.dart';
import 'odata_error_response.dart';

/// Properties for the task that validates connection to SQL Server and source server requirements for online migration
class const ConnectToSourceSqlServerSyncTaskPropertiesResponse({
  /// Key value pairs of client data to attach meta data information to task
  final pulumi.Input<Map<String, String>?>? clientData,

  /// Array of command properties.
  required final pulumi.Input<List<dynamic>> commands,

  /// Array of errors. This is ignored if submitted.
  required final pulumi.Input<List<ODataErrorResponse>> errors,

  /// Task input
  final pulumi.Input<ConnectToSourceSqlServerTaskInputResponse?>? input,

  /// Task output. This is ignored if submitted.
  required final pulumi.Input<List<dynamic>> output,

  /// The state of the task. This is ignored if submitted.
  required final pulumi.Input<String> state,

  /// Task type.
  /// Expected value is 'ConnectToSource.SqlServer.Sync'.
  required final pulumi.Input<String> taskType,
}) {
  /// Typed view of [commands].
  pulumi.Output<
    List<ConnectToSourceSqlServerSyncTaskPropertiesResponseCommandsUnion>
  >
  get commandsValue =>
      commands.toOutput().apply<
        List<ConnectToSourceSqlServerSyncTaskPropertiesResponseCommandsUnion>
      >(
        (items) =>
            pulumi.decodeList<
              ConnectToSourceSqlServerSyncTaskPropertiesResponseCommandsUnion
            >(
              items,
              ConnectToSourceSqlServerSyncTaskPropertiesResponseCommandsUnion
                  .fromValue,
            ),
      );

  /// Typed view of [output].
  pulumi.Output<
    List<ConnectToSourceSqlServerSyncTaskPropertiesResponseOutputUnion>
  >
  get outputValue =>
      output.toOutput().apply<
        List<ConnectToSourceSqlServerSyncTaskPropertiesResponseOutputUnion>
      >(
        (items) =>
            pulumi.decodeList<
              ConnectToSourceSqlServerSyncTaskPropertiesResponseOutputUnion
            >(
              items,
              ConnectToSourceSqlServerSyncTaskPropertiesResponseOutputUnion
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
            ConnectToSourceSqlServerTaskInputResponse,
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
        ConnectToSourceSqlServerTaskInputResponse.fromMap,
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
sealed class ConnectToSourceSqlServerSyncTaskPropertiesResponseCommandsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ConnectToSourceSqlServerSyncTaskPropertiesResponseCommandsUnion item =>
      item,
    MigrateMISyncCompleteCommandPropertiesResponse item =>
      ConnectToSourceSqlServerSyncTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        item,
      ),
    MigrateSyncCompleteCommandPropertiesResponse item =>
      ConnectToSourceSqlServerSyncTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ConnectToSourceSqlServerSyncTaskPropertiesResponseCommandsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ConnectToSourceSqlServerSyncTaskPropertiesResponseCommandsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['commandType']) {
    'Migrate.SqlServer.AzureDbSqlMi.Complete' =>
      ConnectToSourceSqlServerSyncTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        MigrateMISyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    'Migrate.Sync.Complete.Database' =>
      ConnectToSourceSqlServerSyncTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        MigrateSyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ConnectToSourceSqlServerSyncTaskPropertiesResponseCommandsUnion discriminator',
    ),
  };
}

final class const ConnectToSourceSqlServerSyncTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
  final MigrateMISyncCompleteCommandPropertiesResponse value,
) extends ConnectToSourceSqlServerSyncTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.SqlServer.AzureDbSqlMi.Complete',
    ...value.toMap(),
  };
}

final class const ConnectToSourceSqlServerSyncTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
  final MigrateSyncCompleteCommandPropertiesResponse value,
) extends ConnectToSourceSqlServerSyncTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.Sync.Complete.Database',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'resultType' wire property.
sealed class ConnectToSourceSqlServerSyncTaskPropertiesResponseOutputUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ConnectToSourceSqlServerSyncTaskPropertiesResponseOutputUnion item => item,
    ConnectToSourceSqlServerTaskOutputAgentJobLevelResponse item =>
      ConnectToSourceSqlServerSyncTaskPropertiesResponseOutputUnionAsConnectToSourceSqlServerTaskOutputAgentJobLevelResponse(
        item,
      ),
    ConnectToSourceSqlServerTaskOutputDatabaseLevelResponse item =>
      ConnectToSourceSqlServerSyncTaskPropertiesResponseOutputUnionAsConnectToSourceSqlServerTaskOutputDatabaseLevelResponse(
        item,
      ),
    ConnectToSourceSqlServerTaskOutputLoginLevelResponse item =>
      ConnectToSourceSqlServerSyncTaskPropertiesResponseOutputUnionAsConnectToSourceSqlServerTaskOutputLoginLevelResponse(
        item,
      ),
    ConnectToSourceSqlServerTaskOutputTaskLevelResponse item =>
      ConnectToSourceSqlServerSyncTaskPropertiesResponseOutputUnionAsConnectToSourceSqlServerTaskOutputTaskLevelResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ConnectToSourceSqlServerSyncTaskPropertiesResponseOutputUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ConnectToSourceSqlServerSyncTaskPropertiesResponseOutputUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['resultType']) {
    'AgentJobLevelOutput' =>
      ConnectToSourceSqlServerSyncTaskPropertiesResponseOutputUnionAsConnectToSourceSqlServerTaskOutputAgentJobLevelResponse(
        ConnectToSourceSqlServerTaskOutputAgentJobLevelResponse.fromMap(map),
      ),
    'DatabaseLevelOutput' =>
      ConnectToSourceSqlServerSyncTaskPropertiesResponseOutputUnionAsConnectToSourceSqlServerTaskOutputDatabaseLevelResponse(
        ConnectToSourceSqlServerTaskOutputDatabaseLevelResponse.fromMap(map),
      ),
    'LoginLevelOutput' =>
      ConnectToSourceSqlServerSyncTaskPropertiesResponseOutputUnionAsConnectToSourceSqlServerTaskOutputLoginLevelResponse(
        ConnectToSourceSqlServerTaskOutputLoginLevelResponse.fromMap(map),
      ),
    'TaskLevelOutput' =>
      ConnectToSourceSqlServerSyncTaskPropertiesResponseOutputUnionAsConnectToSourceSqlServerTaskOutputTaskLevelResponse(
        ConnectToSourceSqlServerTaskOutputTaskLevelResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ConnectToSourceSqlServerSyncTaskPropertiesResponseOutputUnion discriminator',
    ),
  };
}

final class const ConnectToSourceSqlServerSyncTaskPropertiesResponseOutputUnionAsConnectToSourceSqlServerTaskOutputAgentJobLevelResponse(
  final ConnectToSourceSqlServerTaskOutputAgentJobLevelResponse value,
) extends ConnectToSourceSqlServerSyncTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'AgentJobLevelOutput',
    ...value.toMap(),
  };
}

final class const ConnectToSourceSqlServerSyncTaskPropertiesResponseOutputUnionAsConnectToSourceSqlServerTaskOutputDatabaseLevelResponse(
  final ConnectToSourceSqlServerTaskOutputDatabaseLevelResponse value,
) extends ConnectToSourceSqlServerSyncTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'DatabaseLevelOutput',
    ...value.toMap(),
  };
}

final class const ConnectToSourceSqlServerSyncTaskPropertiesResponseOutputUnionAsConnectToSourceSqlServerTaskOutputLoginLevelResponse(
  final ConnectToSourceSqlServerTaskOutputLoginLevelResponse value,
) extends ConnectToSourceSqlServerSyncTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'LoginLevelOutput',
    ...value.toMap(),
  };
}

final class const ConnectToSourceSqlServerSyncTaskPropertiesResponseOutputUnionAsConnectToSourceSqlServerTaskOutputTaskLevelResponse(
  final ConnectToSourceSqlServerTaskOutputTaskLevelResponse value,
) extends ConnectToSourceSqlServerSyncTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'TaskLevelOutput',
    ...value.toMap(),
  };
}
