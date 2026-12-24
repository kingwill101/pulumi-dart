import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_misync_complete_command_properties_response.dart';
import 'migrate_ssis_task_input_response.dart';
import 'migrate_ssis_task_output_migration_level_response.dart';
import 'migrate_ssis_task_output_project_level_response.dart';
import 'migrate_sync_complete_command_properties_response.dart';
import 'odata_error_response.dart';

/// Properties for task that migrates SSIS packages from SQL Server databases to Azure SQL Database Managed Instance.
class const MigrateSsisTaskPropertiesResponse({
  /// Key value pairs of client data to attach meta data information to task
  final pulumi.Input<Map<String, String>?>? clientData,

  /// Array of command properties.
  required final pulumi.Input<List<dynamic>> commands,

  /// Array of errors. This is ignored if submitted.
  required final pulumi.Input<List<ODataErrorResponse>> errors,

  /// Task input
  final pulumi.Input<MigrateSsisTaskInputResponse?>? input,

  /// Task output. This is ignored if submitted.
  required final pulumi.Input<List<dynamic>> output,

  /// The state of the task. This is ignored if submitted.
  required final pulumi.Input<String> state,

  /// Task type.
  /// Expected value is 'Migrate.Ssis'.
  required final pulumi.Input<String> taskType,
}) {
  /// Typed view of [commands].
  pulumi.Output<List<MigrateSsisTaskPropertiesResponseCommandsUnion>>
  get commandsValue => commands
      .toOutput()
      .apply<List<MigrateSsisTaskPropertiesResponseCommandsUnion>>(
        (items) =>
            pulumi.decodeList<MigrateSsisTaskPropertiesResponseCommandsUnion>(
              items,
              MigrateSsisTaskPropertiesResponseCommandsUnion.fromValue,
            ),
      );

  /// Typed view of [output].
  pulumi.Output<List<MigrateSsisTaskPropertiesResponseOutputUnion>>
  get outputValue => output
      .toOutput()
      .apply<List<MigrateSsisTaskPropertiesResponseOutputUnion>>(
        (items) =>
            pulumi.decodeList<MigrateSsisTaskPropertiesResponseOutputUnion>(
              items,
              MigrateSsisTaskPropertiesResponseOutputUnion.fromValue,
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
            MigrateSsisTaskInputResponse,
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
        MigrateSsisTaskInputResponse.fromMap,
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
sealed class MigrateSsisTaskPropertiesResponseCommandsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MigrateSsisTaskPropertiesResponseCommandsUnion item => item,
    MigrateMISyncCompleteCommandPropertiesResponse item =>
      MigrateSsisTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        item,
      ),
    MigrateSyncCompleteCommandPropertiesResponse item =>
      MigrateSsisTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MigrateSsisTaskPropertiesResponseCommandsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid MigrateSsisTaskPropertiesResponseCommandsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['commandType']) {
    'Migrate.SqlServer.AzureDbSqlMi.Complete' =>
      MigrateSsisTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        MigrateMISyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    'Migrate.Sync.Complete.Database' =>
      MigrateSsisTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        MigrateSyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown MigrateSsisTaskPropertiesResponseCommandsUnion discriminator',
    ),
  };
}

final class const MigrateSsisTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
  final MigrateMISyncCompleteCommandPropertiesResponse value,
) extends MigrateSsisTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.SqlServer.AzureDbSqlMi.Complete',
    ...value.toMap(),
  };
}

final class const MigrateSsisTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
  final MigrateSyncCompleteCommandPropertiesResponse value,
) extends MigrateSsisTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.Sync.Complete.Database',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'resultType' wire property.
sealed class MigrateSsisTaskPropertiesResponseOutputUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MigrateSsisTaskPropertiesResponseOutputUnion item => item,
    MigrateSsisTaskOutputMigrationLevelResponse item =>
      MigrateSsisTaskPropertiesResponseOutputUnionAsMigrateSsisTaskOutputMigrationLevelResponse(
        item,
      ),
    MigrateSsisTaskOutputProjectLevelResponse item =>
      MigrateSsisTaskPropertiesResponseOutputUnionAsMigrateSsisTaskOutputProjectLevelResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MigrateSsisTaskPropertiesResponseOutputUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid MigrateSsisTaskPropertiesResponseOutputUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['resultType']) {
    'MigrationLevelOutput' =>
      MigrateSsisTaskPropertiesResponseOutputUnionAsMigrateSsisTaskOutputMigrationLevelResponse(
        MigrateSsisTaskOutputMigrationLevelResponse.fromMap(map),
      ),
    'SsisProjectLevelOutput' =>
      MigrateSsisTaskPropertiesResponseOutputUnionAsMigrateSsisTaskOutputProjectLevelResponse(
        MigrateSsisTaskOutputProjectLevelResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown MigrateSsisTaskPropertiesResponseOutputUnion discriminator',
    ),
  };
}

final class const MigrateSsisTaskPropertiesResponseOutputUnionAsMigrateSsisTaskOutputMigrationLevelResponse(
  final MigrateSsisTaskOutputMigrationLevelResponse value,
) extends MigrateSsisTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'MigrationLevelOutput',
    ...value.toMap(),
  };
}

final class const MigrateSsisTaskPropertiesResponseOutputUnionAsMigrateSsisTaskOutputProjectLevelResponse(
  final MigrateSsisTaskOutputProjectLevelResponse value,
) extends MigrateSsisTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'SsisProjectLevelOutput',
    ...value.toMap(),
  };
}
