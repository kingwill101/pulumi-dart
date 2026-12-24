import 'package:pulumi/pulumi.dart' as pulumi;

import 'connect_to_target_sql_mitask_input_response.dart';
import 'connect_to_target_sql_mitask_output_response.dart';
import 'migrate_misync_complete_command_properties_response.dart';
import 'migrate_sync_complete_command_properties_response.dart';
import 'odata_error_response.dart';

/// Properties for the task that validates connection to Azure SQL Database Managed Instance
class const ConnectToTargetSqlMITaskPropertiesResponse({
  /// Key value pairs of client data to attach meta data information to task
  final pulumi.Input<Map<String, String>?>? clientData,

  /// Array of command properties.
  required final pulumi.Input<List<dynamic>> commands,

  /// Array of errors. This is ignored if submitted.
  required final pulumi.Input<List<ODataErrorResponse>> errors,

  /// Task input
  final pulumi.Input<ConnectToTargetSqlMITaskInputResponse?>? input,

  /// Task output. This is ignored if submitted.
  required final pulumi.Input<List<ConnectToTargetSqlMITaskOutputResponse>>
  output,

  /// The state of the task. This is ignored if submitted.
  required final pulumi.Input<String> state,

  /// Task type.
  /// Expected value is 'ConnectToTarget.AzureSqlDbMI'.
  required final pulumi.Input<String> taskType,
}) {
  /// Typed view of [commands].
  pulumi.Output<List<ConnectToTargetSqlMITaskPropertiesResponseCommandsUnion>>
  get commandsValue => commands
      .toOutput()
      .apply<List<ConnectToTargetSqlMITaskPropertiesResponseCommandsUnion>>(
        (items) =>
            pulumi.decodeList<
              ConnectToTargetSqlMITaskPropertiesResponseCommandsUnion
            >(
              items,
              ConnectToTargetSqlMITaskPropertiesResponseCommandsUnion.fromValue,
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
            ConnectToTargetSqlMITaskInputResponse,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'output':
          pulumi.Input.mapInputValue<
            List<ConnectToTargetSqlMITaskOutputResponse>,
            List<Map<String, dynamic>>
          >(
            output,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectToTargetSqlMITaskOutputResponse,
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
        ConnectToTargetSqlMITaskInputResponse.fromMap,
      ),
      output: pulumi.decodeInput(
        map['output'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectToTargetSqlMITaskOutputResponse.fromMap,
        ),
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      taskType: pulumi.decodeInput(map['taskType'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'commandType' wire property.
sealed class ConnectToTargetSqlMITaskPropertiesResponseCommandsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ConnectToTargetSqlMITaskPropertiesResponseCommandsUnion item => item,
    MigrateMISyncCompleteCommandPropertiesResponse item =>
      ConnectToTargetSqlMITaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        item,
      ),
    MigrateSyncCompleteCommandPropertiesResponse item =>
      ConnectToTargetSqlMITaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ConnectToTargetSqlMITaskPropertiesResponseCommandsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ConnectToTargetSqlMITaskPropertiesResponseCommandsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['commandType']) {
    'Migrate.SqlServer.AzureDbSqlMi.Complete' =>
      ConnectToTargetSqlMITaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        MigrateMISyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    'Migrate.Sync.Complete.Database' =>
      ConnectToTargetSqlMITaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        MigrateSyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ConnectToTargetSqlMITaskPropertiesResponseCommandsUnion discriminator',
    ),
  };
}

final class const ConnectToTargetSqlMITaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
  final MigrateMISyncCompleteCommandPropertiesResponse value,
) extends ConnectToTargetSqlMITaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.SqlServer.AzureDbSqlMi.Complete',
    ...value.toMap(),
  };
}

final class const ConnectToTargetSqlMITaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
  final MigrateSyncCompleteCommandPropertiesResponse value,
) extends ConnectToTargetSqlMITaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.Sync.Complete.Database',
    ...value.toMap(),
  };
}
