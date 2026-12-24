import 'package:pulumi/pulumi.dart' as pulumi;

import 'migrate_misync_complete_command_properties_response.dart';
import 'migrate_sync_complete_command_properties_response.dart';
import 'mongo_db_collection_progress_response.dart';
import 'mongo_db_database_progress_response.dart';
import 'mongo_db_migration_progress_response.dart';
import 'mongo_db_migration_settings_response.dart';
import 'odata_error_response.dart';

/// Properties for the task that migrates data between MongoDB data sources
class const MigrateMongoDbTaskPropertiesResponse({
  /// Key value pairs of client data to attach meta data information to task
  final pulumi.Input<Map<String, String>?>? clientData,

  /// Array of command properties.
  required final pulumi.Input<List<dynamic>> commands,

  /// Array of errors. This is ignored if submitted.
  required final pulumi.Input<List<ODataErrorResponse>> errors,

  /// Describes how a MongoDB data migration should be performed
  final pulumi.Input<MongoDbMigrationSettingsResponse?>? input,
  required final pulumi.Input<List<dynamic>> output,

  /// The state of the task. This is ignored if submitted.
  required final pulumi.Input<String> state,

  /// Task type.
  /// Expected value is 'Migrate.MongoDb'.
  required final pulumi.Input<String> taskType,
}) {
  /// Typed view of [commands].
  pulumi.Output<List<MigrateMongoDbTaskPropertiesResponseCommandsUnion>>
  get commandsValue => commands
      .toOutput()
      .apply<List<MigrateMongoDbTaskPropertiesResponseCommandsUnion>>(
        (items) => pulumi
            .decodeList<MigrateMongoDbTaskPropertiesResponseCommandsUnion>(
              items,
              MigrateMongoDbTaskPropertiesResponseCommandsUnion.fromValue,
            ),
      );

  /// Typed view of [output].
  pulumi.Output<List<MigrateMongoDbTaskPropertiesResponseOutputUnion>>
  get outputValue => output
      .toOutput()
      .apply<List<MigrateMongoDbTaskPropertiesResponseOutputUnion>>(
        (items) =>
            pulumi.decodeList<MigrateMongoDbTaskPropertiesResponseOutputUnion>(
              items,
              MigrateMongoDbTaskPropertiesResponseOutputUnion.fromValue,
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
            MongoDbMigrationSettingsResponse,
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
        MongoDbMigrationSettingsResponse.fromMap,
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
sealed class MigrateMongoDbTaskPropertiesResponseCommandsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MigrateMongoDbTaskPropertiesResponseCommandsUnion item => item,
    MigrateMISyncCompleteCommandPropertiesResponse item =>
      MigrateMongoDbTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        item,
      ),
    MigrateSyncCompleteCommandPropertiesResponse item =>
      MigrateMongoDbTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MigrateMongoDbTaskPropertiesResponseCommandsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid MigrateMongoDbTaskPropertiesResponseCommandsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['commandType']) {
    'Migrate.SqlServer.AzureDbSqlMi.Complete' =>
      MigrateMongoDbTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
        MigrateMISyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    'Migrate.Sync.Complete.Database' =>
      MigrateMongoDbTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
        MigrateSyncCompleteCommandPropertiesResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown MigrateMongoDbTaskPropertiesResponseCommandsUnion discriminator',
    ),
  };
}

final class const MigrateMongoDbTaskPropertiesResponseCommandsUnionAsMigrateMISyncCompleteCommandPropertiesResponse(
  final MigrateMISyncCompleteCommandPropertiesResponse value,
) extends MigrateMongoDbTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.SqlServer.AzureDbSqlMi.Complete',
    ...value.toMap(),
  };
}

final class const MigrateMongoDbTaskPropertiesResponseCommandsUnionAsMigrateSyncCompleteCommandPropertiesResponse(
  final MigrateSyncCompleteCommandPropertiesResponse value,
) extends MigrateMongoDbTaskPropertiesResponseCommandsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'commandType': 'Migrate.Sync.Complete.Database',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'resultType' wire property.
sealed class MigrateMongoDbTaskPropertiesResponseOutputUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    MigrateMongoDbTaskPropertiesResponseOutputUnion item => item,
    MongoDbCollectionProgressResponse item =>
      MigrateMongoDbTaskPropertiesResponseOutputUnionAsMongoDbCollectionProgressResponse(
        item,
      ),
    MongoDbDatabaseProgressResponse item =>
      MigrateMongoDbTaskPropertiesResponseOutputUnionAsMongoDbDatabaseProgressResponse(
        item,
      ),
    MongoDbMigrationProgressResponse item =>
      MigrateMongoDbTaskPropertiesResponseOutputUnionAsMongoDbMigrationProgressResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      MigrateMongoDbTaskPropertiesResponseOutputUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid MigrateMongoDbTaskPropertiesResponseOutputUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['resultType']) {
    'Collection' =>
      MigrateMongoDbTaskPropertiesResponseOutputUnionAsMongoDbCollectionProgressResponse(
        MongoDbCollectionProgressResponse.fromMap(map),
      ),
    'Database' =>
      MigrateMongoDbTaskPropertiesResponseOutputUnionAsMongoDbDatabaseProgressResponse(
        MongoDbDatabaseProgressResponse.fromMap(map),
      ),
    'Migration' =>
      MigrateMongoDbTaskPropertiesResponseOutputUnionAsMongoDbMigrationProgressResponse(
        MongoDbMigrationProgressResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown MigrateMongoDbTaskPropertiesResponseOutputUnion discriminator',
    ),
  };
}

final class const MigrateMongoDbTaskPropertiesResponseOutputUnionAsMongoDbCollectionProgressResponse(
  final MongoDbCollectionProgressResponse value,
) extends MigrateMongoDbTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {
    'resultType': 'Collection',
    ...value.toMap(),
  };
}

final class const MigrateMongoDbTaskPropertiesResponseOutputUnionAsMongoDbDatabaseProgressResponse(
  final MongoDbDatabaseProgressResponse value,
) extends MigrateMongoDbTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {'resultType': 'Database', ...value.toMap()};
}

final class const MigrateMongoDbTaskPropertiesResponseOutputUnionAsMongoDbMigrationProgressResponse(
  final MongoDbMigrationProgressResponse value,
) extends MigrateMongoDbTaskPropertiesResponseOutputUnion {
  @override
  Map<String, dynamic> toMap() => {'resultType': 'Migration', ...value.toMap()};
}
