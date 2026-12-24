import 'package:pulumi/pulumi.dart' as pulumi;

import 'connect_to_target_azure_db_for_postgre_sql_sync_task_input_response.dart';
import 'connect_to_target_azure_db_for_postgre_sql_sync_task_output_response.dart';
import 'migrate_misync_complete_command_properties_response.dart';
import 'migrate_sync_complete_command_properties_response.dart';
import 'odata_error_response.dart';

/// Properties for the task that validates connection to Azure Database For PostgreSQL server and target server requirements for online migration
class const ConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponse({
  /// Key value pairs of client data to attach meta data information to task
  final pulumi.Input<Map<String, String>?>? clientData,

  /// Array of command properties.
  required final pulumi.Input<List<dynamic>> commands,

  /// Array of errors. This is ignored if submitted.
  required final pulumi.Input<List<ODataErrorResponse>> errors,

  /// Task input
  final pulumi.Input<ConnectToTargetAzureDbForPostgreSqlSyncTaskInputResponse?>?
  input,

  /// Task output. This is ignored if submitted.
  required final pulumi.Input<
    List<ConnectToTargetAzureDbForPostgreSqlSyncTaskOutputResponse>
  >
  output,

  /// The state of the task. This is ignored if submitted.
  required final pulumi.Input<String> state,

  /// Task type.
  /// Expected value is 'ConnectToTarget.AzureDbForPostgreSql.Sync'.
  required final pulumi.Input<String> taskType,
}) {
  /// Typed view of [commands].
  pulumi.Output<
    List<
      ConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion
    >
  >
  get commandsValue =>
      commands.toOutput().apply<
        List<
          ConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion
        >
      >(
        (items) =>
            pulumi.decodeList<
              ConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion
            >(
              items,
              ConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion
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
            ConnectToTargetAzureDbForPostgreSqlSyncTaskInputResponse,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'output':
          pulumi.Input.mapInputValue<
            List<ConnectToTargetAzureDbForPostgreSqlSyncTaskOutputResponse>,
            List<Map<String, dynamic>>
          >(
            output,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectToTargetAzureDbForPostgreSqlSyncTaskOutputResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
        ConnectToTargetAzureDbForPostgreSqlSyncTaskInputResponse.fromMap,
      ),
      output: pulumi.decodeInput(
        map['output'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectToTargetAzureDbForPostgreSqlSyncTaskOutputResponse.fromMap,
        ),
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      taskType: pulumi.decodeInput(map['taskType'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'commandType' wire property.
sealed class ConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion
    item =>
      item,
    MigrateMISyncCompleteCommandPropertiesResponse item =>
      ConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        item,
      ),
    MigrateSyncCompleteCommandPropertiesResponse item =>
      ConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid ConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['commandType']) {
    'Migrate.SqlServer.AzureDbSqlMi.Complete' =>
      ConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        MigrateMISyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    'Migrate.Sync.Complete.Database' =>
      ConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        MigrateSyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion discriminator',
    ),
  };
}

final class const ConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
  final MigrateMISyncCompleteCommandPropertiesResponse value,
) extends
    ConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.SqlServer.AzureDbSqlMi.Complete',
    ...value.toMap(),
  };
}

final class const ConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
  final MigrateSyncCompleteCommandPropertiesResponse value,
) extends
    ConnectToTargetAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.Sync.Complete.Database',
    ...value.toMap(),
  };
}
