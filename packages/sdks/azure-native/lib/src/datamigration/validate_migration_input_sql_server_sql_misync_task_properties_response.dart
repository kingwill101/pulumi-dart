import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_misync_complete_command_properties_response.dart';
import 'migrate_sync_complete_command_properties_response.dart';
import 'odata_error_response.dart';
import 'validate_migration_input_sql_server_sql_misync_task_input_response.dart';
import 'validate_migration_input_sql_server_sql_misync_task_output_response.dart';

/// Properties for task that validates migration input for SQL to Azure SQL Database Managed Instance sync scenario
class const ValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponse({
  /// Key value pairs of client data to attach meta data information to task
  final pulumi.Input<Map<String, String>?>? clientData,

  /// Array of command properties.
  required final pulumi.Input<List<dynamic>> commands,

  /// Array of errors. This is ignored if submitted.
  required final pulumi.Input<List<ODataErrorResponse>> errors,

  /// Task input
  final pulumi.Input<
    ValidateMigrationInputSqlServerSqlMISyncTaskInputResponse?
  >?
  input,

  /// Task output. This is ignored if submitted.
  required final pulumi.Input<
    List<ValidateMigrationInputSqlServerSqlMISyncTaskOutputResponse>
  >
  output,

  /// The state of the task. This is ignored if submitted.
  required final pulumi.Input<String> state,

  /// Task type.
  /// Expected value is 'ValidateMigrationInput.SqlServer.AzureSqlDbMI.Sync.LRS'.
  required final pulumi.Input<String> taskType,
}) {
  /// Typed view of [commands].
  pulumi.Output<
    List<
      ValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponseCommandsUnion
    >
  >
  get commandsValue =>
      commands.toOutput().apply<
        List<
          ValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponseCommandsUnion
        >
      >(
        (items) =>
            pulumi.decodeList<
              ValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponseCommandsUnion
            >(
              items,
              ValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponseCommandsUnion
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
            ValidateMigrationInputSqlServerSqlMISyncTaskInputResponse,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'output':
          pulumi.Input.mapInputValue<
            List<ValidateMigrationInputSqlServerSqlMISyncTaskOutputResponse>,
            List<Map<String, dynamic>>
          >(
            output,
            (value) =>
                pulumi.Input.encodeList<
                  ValidateMigrationInputSqlServerSqlMISyncTaskOutputResponse,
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
        ValidateMigrationInputSqlServerSqlMISyncTaskInputResponse.fromMap,
      ),
      output: pulumi.decodeInput(
        map['output'],
        (value) => pulumi.decodeObjectList(
          value,
          ValidateMigrationInputSqlServerSqlMISyncTaskOutputResponse.fromMap,
        ),
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      taskType: pulumi.decodeInput(map['taskType'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'commandType' wire property.
sealed class ValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponseCommandsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponseCommandsUnion
    item =>
      item,
    MigrateMISyncCompleteCommandPropertiesResponse item =>
      ValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        item,
      ),
    MigrateSyncCompleteCommandPropertiesResponse item =>
      ValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponseCommandsUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid ValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponseCommandsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['commandType']) {
    'Migrate.SqlServer.AzureDbSqlMi.Complete' =>
      ValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        MigrateMISyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    'Migrate.Sync.Complete.Database' =>
      ValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        MigrateSyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponseCommandsUnion discriminator',
    ),
  };
}

final class const ValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
  final MigrateMISyncCompleteCommandPropertiesResponse value,
) extends
    ValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.SqlServer.AzureDbSqlMi.Complete',
    ...value.toMap(),
  };
}

final class const ValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
  final MigrateSyncCompleteCommandPropertiesResponse value,
) extends
    ValidateMigrationInputSqlServerSqlMISyncTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.Sync.Complete.Database',
    ...value.toMap(),
  };
}
