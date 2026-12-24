import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_user_tables_sql_task_input_response.dart';
import 'get_user_tables_sql_task_output_response.dart';
import 'migrate_misync_complete_command_properties_response.dart';
import 'migrate_sync_complete_command_properties_response.dart';
import 'odata_error_response.dart';

/// Properties for the task that collects user tables for the given list of databases
class const GetUserTablesSqlTaskPropertiesResponse({
  /// Key value pairs of client data to attach meta data information to task
  final pulumi.Input<Map<String, String>?>? clientData,

  /// Array of command properties.
  required final pulumi.Input<List<dynamic>> commands,

  /// Array of errors. This is ignored if submitted.
  required final pulumi.Input<List<ODataErrorResponse>> errors,

  /// Task input
  final pulumi.Input<GetUserTablesSqlTaskInputResponse?>? input,

  /// Task output. This is ignored if submitted.
  required final pulumi.Input<List<GetUserTablesSqlTaskOutputResponse>> output,

  /// The state of the task. This is ignored if submitted.
  required final pulumi.Input<String> state,

  /// Task id
  final pulumi.Input<String?>? taskId,

  /// Task type.
  /// Expected value is 'GetUserTables.Sql'.
  required final pulumi.Input<String> taskType,
}) {
  /// Typed view of [commands].
  pulumi.Output<List<GetUserTablesSqlTaskPropertiesResponseCommandsUnion>>
  get commandsValue => commands
      .toOutput()
      .apply<List<GetUserTablesSqlTaskPropertiesResponseCommandsUnion>>(
        (items) => pulumi
            .decodeList<GetUserTablesSqlTaskPropertiesResponseCommandsUnion>(
              items,
              GetUserTablesSqlTaskPropertiesResponseCommandsUnion.fromValue,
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
            GetUserTablesSqlTaskInputResponse,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'output':
          pulumi.Input.mapInputValue<
            List<GetUserTablesSqlTaskOutputResponse>,
            List<Map<String, dynamic>>
          >(
            output,
            (value) =>
                pulumi.Input.encodeList<
                  GetUserTablesSqlTaskOutputResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
        GetUserTablesSqlTaskInputResponse.fromMap,
      ),
      output: pulumi.decodeInput(
        map['output'],
        (value) => pulumi.decodeObjectList(
          value,
          GetUserTablesSqlTaskOutputResponse.fromMap,
        ),
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      taskId: pulumi.decodeOptionalInput(map['taskId'], pulumi.decodeString),
      taskType: pulumi.decodeInput(map['taskType'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'commandType' wire property.
sealed class GetUserTablesSqlTaskPropertiesResponseCommandsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetUserTablesSqlTaskPropertiesResponseCommandsUnion item => item,
    MigrateMISyncCompleteCommandPropertiesResponse item =>
      GetUserTablesSqlTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        item,
      ),
    MigrateSyncCompleteCommandPropertiesResponse item =>
      GetUserTablesSqlTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetUserTablesSqlTaskPropertiesResponseCommandsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetUserTablesSqlTaskPropertiesResponseCommandsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['commandType']) {
    'Migrate.SqlServer.AzureDbSqlMi.Complete' =>
      GetUserTablesSqlTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        MigrateMISyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    'Migrate.Sync.Complete.Database' =>
      GetUserTablesSqlTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        MigrateSyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetUserTablesSqlTaskPropertiesResponseCommandsUnion discriminator',
    ),
  };
}

final class const GetUserTablesSqlTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
  final MigrateMISyncCompleteCommandPropertiesResponse value,
) extends GetUserTablesSqlTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.SqlServer.AzureDbSqlMi.Complete',
    ...value.toMap(),
  };
}

final class const GetUserTablesSqlTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
  final MigrateSyncCompleteCommandPropertiesResponse value,
) extends GetUserTablesSqlTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.Sync.Complete.Database',
    ...value.toMap(),
  };
}
