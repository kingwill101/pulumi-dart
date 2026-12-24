import 'package:pulumi/pulumi.dart' as pulumi;

import 'connect_to_source_sql_server_task_input_response.dart';
import 'connect_to_source_sql_server_task_output_agent_job_level_response.dart';
import 'connect_to_source_sql_server_task_output_database_level_response.dart';
import 'connect_to_source_sql_server_task_output_login_level_response.dart';
import 'connect_to_source_sql_server_task_output_task_level_response.dart';
import 'migrate_misync_complete_command_properties_response.dart';
import 'migrate_sync_complete_command_properties_response.dart';
import 'odata_error_response.dart';

/// Properties for the task that validates connection to SQL Server and also validates source server requirements
class const ConnectToSourceSqlServerTaskPropertiesResponse({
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

  /// Task id
  final pulumi.Input<String?>? taskId,

  /// Task type.
  /// Expected value is 'ConnectToSource.SqlServer'.
  required final pulumi.Input<String> taskType,
}) {
  /// Typed view of [commands].
  pulumi.Output<
    List<ConnectToSourceSqlServerTaskPropertiesResponseCommandsUnion>
  >
  get commandsValue => commands
      .toOutput()
      .apply<List<ConnectToSourceSqlServerTaskPropertiesResponseCommandsUnion>>(
        (items) =>
            pulumi.decodeList<
              ConnectToSourceSqlServerTaskPropertiesResponseCommandsUnion
            >(
              items,
              ConnectToSourceSqlServerTaskPropertiesResponseCommandsUnion
                  .fromValue,
            ),
      );

  /// Typed view of [output].
  pulumi.Output<List<ConnectToSourceSqlServerTaskPropertiesResponseOutputUnion>>
  get outputValue => output
      .toOutput()
      .apply<List<ConnectToSourceSqlServerTaskPropertiesResponseOutputUnion>>(
        (items) =>
            pulumi.decodeList<
              ConnectToSourceSqlServerTaskPropertiesResponseOutputUnion
            >(
              items,
              ConnectToSourceSqlServerTaskPropertiesResponseOutputUnion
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
        ConnectToSourceSqlServerTaskInputResponse.fromMap,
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
sealed class ConnectToSourceSqlServerTaskPropertiesResponseCommandsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ConnectToSourceSqlServerTaskPropertiesResponseCommandsUnion item => item,
    MigrateMISyncCompleteCommandPropertiesResponse item =>
      ConnectToSourceSqlServerTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        item,
      ),
    MigrateSyncCompleteCommandPropertiesResponse item =>
      ConnectToSourceSqlServerTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ConnectToSourceSqlServerTaskPropertiesResponseCommandsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ConnectToSourceSqlServerTaskPropertiesResponseCommandsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['commandType']) {
    'Migrate.SqlServer.AzureDbSqlMi.Complete' =>
      ConnectToSourceSqlServerTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        MigrateMISyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    'Migrate.Sync.Complete.Database' =>
      ConnectToSourceSqlServerTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        MigrateSyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ConnectToSourceSqlServerTaskPropertiesResponseCommandsUnion discriminator',
    ),
  };
}

final class const ConnectToSourceSqlServerTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
  final MigrateMISyncCompleteCommandPropertiesResponse value,
) extends ConnectToSourceSqlServerTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.SqlServer.AzureDbSqlMi.Complete',
    ...value.toMap(),
  };
}

final class const ConnectToSourceSqlServerTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
  final MigrateSyncCompleteCommandPropertiesResponse value,
) extends ConnectToSourceSqlServerTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.Sync.Complete.Database',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'resultType' wire property.
sealed class ConnectToSourceSqlServerTaskPropertiesResponseOutputUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ConnectToSourceSqlServerTaskPropertiesResponseOutputUnion item => item,
    ConnectToSourceSqlServerTaskOutputAgentJobLevelResponse item =>
      ConnectToSourceSqlServerTaskPropertiesResponseOutputUnionAsConnectToSourceSqlServerTaskOutputAgentJobLevelResponse(
        item,
      ),
    ConnectToSourceSqlServerTaskOutputDatabaseLevelResponse item =>
      ConnectToSourceSqlServerTaskPropertiesResponseOutputUnionAsConnectToSourceSqlServerTaskOutputDatabaseLevelResponse(
        item,
      ),
    ConnectToSourceSqlServerTaskOutputLoginLevelResponse item =>
      ConnectToSourceSqlServerTaskPropertiesResponseOutputUnionAsConnectToSourceSqlServerTaskOutputLoginLevelResponse(
        item,
      ),
    ConnectToSourceSqlServerTaskOutputTaskLevelResponse item =>
      ConnectToSourceSqlServerTaskPropertiesResponseOutputUnionAsConnectToSourceSqlServerTaskOutputTaskLevelResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ConnectToSourceSqlServerTaskPropertiesResponseOutputUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ConnectToSourceSqlServerTaskPropertiesResponseOutputUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['resultType']) {
    'AgentJobLevelOutput' =>
      ConnectToSourceSqlServerTaskPropertiesResponseOutputUnionAsConnectToSourceSqlServerTaskOutputAgentJobLevelResponse(
        ConnectToSourceSqlServerTaskOutputAgentJobLevelResponse.fromMap(map),
      ),
    'DatabaseLevelOutput' =>
      ConnectToSourceSqlServerTaskPropertiesResponseOutputUnionAsConnectToSourceSqlServerTaskOutputDatabaseLevelResponse(
        ConnectToSourceSqlServerTaskOutputDatabaseLevelResponse.fromMap(map),
      ),
    'LoginLevelOutput' =>
      ConnectToSourceSqlServerTaskPropertiesResponseOutputUnionAsConnectToSourceSqlServerTaskOutputLoginLevelResponse(
        ConnectToSourceSqlServerTaskOutputLoginLevelResponse.fromMap(map),
      ),
    'TaskLevelOutput' =>
      ConnectToSourceSqlServerTaskPropertiesResponseOutputUnionAsConnectToSourceSqlServerTaskOutputTaskLevelResponse(
        ConnectToSourceSqlServerTaskOutputTaskLevelResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ConnectToSourceSqlServerTaskPropertiesResponseOutputUnion discriminator',
    ),
  };
}

final class const ConnectToSourceSqlServerTaskPropertiesResponseOutputUnionAsConnectToSourceSqlServerTaskOutputAgentJobLevelResponse(
  final ConnectToSourceSqlServerTaskOutputAgentJobLevelResponse value,
) extends ConnectToSourceSqlServerTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'AgentJobLevelOutput',
    ...value.toMap(),
  };
}

final class const ConnectToSourceSqlServerTaskPropertiesResponseOutputUnionAsConnectToSourceSqlServerTaskOutputDatabaseLevelResponse(
  final ConnectToSourceSqlServerTaskOutputDatabaseLevelResponse value,
) extends ConnectToSourceSqlServerTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'DatabaseLevelOutput',
    ...value.toMap(),
  };
}

final class const ConnectToSourceSqlServerTaskPropertiesResponseOutputUnionAsConnectToSourceSqlServerTaskOutputLoginLevelResponse(
  final ConnectToSourceSqlServerTaskOutputLoginLevelResponse value,
) extends ConnectToSourceSqlServerTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'LoginLevelOutput',
    ...value.toMap(),
  };
}

final class const ConnectToSourceSqlServerTaskPropertiesResponseOutputUnionAsConnectToSourceSqlServerTaskOutputTaskLevelResponse(
  final ConnectToSourceSqlServerTaskOutputTaskLevelResponse value,
) extends ConnectToSourceSqlServerTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'TaskLevelOutput',
    ...value.toMap(),
  };
}
