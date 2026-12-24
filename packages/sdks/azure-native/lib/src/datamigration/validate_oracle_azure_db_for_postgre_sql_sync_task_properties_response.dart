import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_misync_complete_command_properties_response.dart';
import 'migrate_oracle_azure_db_postgre_sql_sync_task_input_response.dart';
import 'migrate_sync_complete_command_properties_response.dart';
import 'odata_error_response.dart';
import 'validate_oracle_azure_db_postgre_sql_sync_task_output_response.dart';

/// Properties for the task that validates a migration for Oracle to Azure Database for PostgreSQL for online migrations
class const ValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponse({
  /// Key value pairs of client data to attach meta data information to task
  final pulumi.Input<Map<String, String>?>? clientData,

  /// Array of command properties.
  required final pulumi.Input<List<dynamic>> commands,

  /// Array of errors. This is ignored if submitted.
  required final pulumi.Input<List<ODataErrorResponse>> errors,

  /// Input for the task that migrates Oracle databases to Azure Database for PostgreSQL for online migrations
  final pulumi.Input<MigrateOracleAzureDbPostgreSqlSyncTaskInputResponse?>?
  input,

  /// An array containing a single validation error response object
  required final pulumi.Input<
    List<ValidateOracleAzureDbPostgreSqlSyncTaskOutputResponse>
  >
  output,

  /// The state of the task. This is ignored if submitted.
  required final pulumi.Input<String> state,

  /// Task type.
  /// Expected value is 'Validate.Oracle.AzureDbPostgreSql.Sync'.
  required final pulumi.Input<String> taskType,
}) {
  /// Typed view of [commands].
  pulumi.Output<
    List<
      ValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion
    >
  >
  get commandsValue =>
      commands.toOutput().apply<
        List<
          ValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion
        >
      >(
        (items) =>
            pulumi.decodeList<
              ValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion
            >(
              items,
              ValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion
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
            MigrateOracleAzureDbPostgreSqlSyncTaskInputResponse,
            Map<String, dynamic>
          >(input, (value) => value.toMap()),
      'output':
          pulumi.Input.mapInputValue<
            List<ValidateOracleAzureDbPostgreSqlSyncTaskOutputResponse>,
            List<Map<String, dynamic>>
          >(
            output,
            (value) =>
                pulumi.Input.encodeList<
                  ValidateOracleAzureDbPostgreSqlSyncTaskOutputResponse,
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
        MigrateOracleAzureDbPostgreSqlSyncTaskInputResponse.fromMap,
      ),
      output: pulumi.decodeInput(
        map['output'],
        (value) => pulumi.decodeObjectList(
          value,
          ValidateOracleAzureDbPostgreSqlSyncTaskOutputResponse.fromMap,
        ),
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      taskType: pulumi.decodeInput(map['taskType'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'commandType' wire property.
sealed class ValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion
    item =>
      item,
    MigrateMISyncCompleteCommandPropertiesResponse item =>
      ValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        item,
      ),
    MigrateSyncCompleteCommandPropertiesResponse item =>
      ValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion
          .fromMap,
    ),
    _ => throw FormatException(
      'Invalid ValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['commandType']) {
    'Migrate.SqlServer.AzureDbSqlMi.Complete' =>
      ValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        MigrateMISyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    'Migrate.Sync.Complete.Database' =>
      ValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        MigrateSyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion discriminator',
    ),
  };
}

final class const ValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
  final MigrateMISyncCompleteCommandPropertiesResponse value,
) extends
    ValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.SqlServer.AzureDbSqlMi.Complete',
    ...value.toMap(),
  };
}

final class const ValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
  final MigrateSyncCompleteCommandPropertiesResponse value,
) extends
    ValidateOracleAzureDbForPostgreSqlSyncTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.Sync.Complete.Database',
    ...value.toMap(),
  };
}
