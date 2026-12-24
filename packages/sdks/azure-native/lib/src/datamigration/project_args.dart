import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_active_directory_app.dart';
import 'database_info.dart';
import 'mi_sql_connection_info.dart';
import 'mongo_db_connection_info.dart';
import 'my_sql_connection_info.dart';
import 'oracle_connection_info.dart';
import 'postgre_sql_connection_info.dart';
import 'sql_connection_info.dart';

/// {@template pulumi_datamigration_project_args_doc}
/// The set of arguments for Project.
/// {@endtemplate}
/// {@macro pulumi_datamigration_project_args_doc}
class const ProjectArgs({
  /// Field that defines the Azure active directory application info, used to connect to the target Azure resource
  final pulumi.Input<AzureActiveDirectoryApp?>? azureAuthenticationInfo,

  /// List of DatabaseInfo
  final pulumi.Input<List<DatabaseInfo>?>? databasesInfo,

  /// Name of the resource group
  required final pulumi.Input<String> groupName,
  final pulumi.Input<String?>? location,

  /// Name of the project
  final pulumi.Input<String?>? projectName,

  /// Name of the service
  required final pulumi.Input<String> serviceName,

  /// Information for connecting to source
  final pulumi.Input<dynamic>? sourceConnectionInfo,

  /// Source platform for the project
  required final pulumi.Input<dynamic> sourcePlatform,
  final pulumi.Input<Map<String, String>?>? tags,

  /// Information for connecting to target
  final pulumi.Input<dynamic>? targetConnectionInfo,

  /// Target platform for the project
  required final pulumi.Input<dynamic> targetPlatform,
}) {
  /// Typed view of [sourceConnectionInfo].
  pulumi.Output<ProjectArgsSourceConnectionInfoUnion?>?
  get sourceConnectionInfoValue => switch (sourceConnectionInfo) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<ProjectArgsSourceConnectionInfoUnion?>(
        input,
        (value) => value == null
            ? null
            : ProjectArgsSourceConnectionInfoUnion.fromValue(value),
      ),
  };

  /// Typed view of [targetConnectionInfo].
  pulumi.Output<ProjectArgsTargetConnectionInfoUnion?>?
  get targetConnectionInfoValue => switch (targetConnectionInfo) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<ProjectArgsTargetConnectionInfoUnion?>(
        input,
        (value) => value == null
            ? null
            : ProjectArgsTargetConnectionInfoUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureAuthenticationInfo':
          ?pulumi.Input.mapOptionalInputValue<
            AzureActiveDirectoryApp,
            Map<String, dynamic>
          >(azureAuthenticationInfo, (value) => value.toMap()),
      'databasesInfo':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatabaseInfo>,
            List<Map<String, dynamic>>
          >(
            databasesInfo,
            (value) =>
                pulumi.Input.encodeList<DatabaseInfo, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'groupName': groupName,
      'location': ?location,
      'projectName': ?projectName,
      'serviceName': serviceName,
      'sourceConnectionInfo': ?sourceConnectionInfo,
      'sourcePlatform': sourcePlatform,
      'tags': ?tags,
      'targetConnectionInfo': ?targetConnectionInfo,
      'targetPlatform': targetPlatform,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureAuthenticationInfo: pulumi.decodeOptionalObjectInput(
        map['azureAuthenticationInfo'],
        AzureActiveDirectoryApp.fromMap,
      ),
      databasesInfo: pulumi.decodeOptionalInput(
        map['databasesInfo'],
        (value) => pulumi.decodeObjectList(value, DatabaseInfo.fromMap),
      ),
      groupName: pulumi.decodeInput(map['groupName'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeOptionalInput(
        map['projectName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      sourceConnectionInfo: pulumi.decodeOptionalInput(
        map['sourceConnectionInfo'],
        (value) => value,
      ),
      sourcePlatform: pulumi.decodeInput(
        map['sourcePlatform'],
        (value) => value,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetConnectionInfo: pulumi.decodeOptionalInput(
        map['targetConnectionInfo'],
        (value) => value,
      ),
      targetPlatform: pulumi.decodeInput(
        map['targetPlatform'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class ProjectArgsSourceConnectionInfoUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ProjectArgsSourceConnectionInfoUnion item => item,
    MiSqlConnectionInfo item =>
      ProjectArgsSourceConnectionInfoUnionAsMiSqlConnectionInfo(item),
    MongoDbConnectionInfo item =>
      ProjectArgsSourceConnectionInfoUnionAsMongoDbConnectionInfo(item),
    MySqlConnectionInfo item =>
      ProjectArgsSourceConnectionInfoUnionAsMySqlConnectionInfo(item),
    OracleConnectionInfo item =>
      ProjectArgsSourceConnectionInfoUnionAsOracleConnectionInfo(item),
    PostgreSqlConnectionInfo item =>
      ProjectArgsSourceConnectionInfoUnionAsPostgreSqlConnectionInfo(item),
    SqlConnectionInfo item =>
      ProjectArgsSourceConnectionInfoUnionAsSqlConnectionInfo(item),
    Map map => pulumi.decodeObject(
      map,
      ProjectArgsSourceConnectionInfoUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ProjectArgsSourceConnectionInfoUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'MiSqlConnectionInfo' =>
      ProjectArgsSourceConnectionInfoUnionAsMiSqlConnectionInfo(
        MiSqlConnectionInfo.fromMap(map),
      ),
    'MongoDbConnectionInfo' =>
      ProjectArgsSourceConnectionInfoUnionAsMongoDbConnectionInfo(
        MongoDbConnectionInfo.fromMap(map),
      ),
    'MySqlConnectionInfo' =>
      ProjectArgsSourceConnectionInfoUnionAsMySqlConnectionInfo(
        MySqlConnectionInfo.fromMap(map),
      ),
    'OracleConnectionInfo' =>
      ProjectArgsSourceConnectionInfoUnionAsOracleConnectionInfo(
        OracleConnectionInfo.fromMap(map),
      ),
    'PostgreSqlConnectionInfo' =>
      ProjectArgsSourceConnectionInfoUnionAsPostgreSqlConnectionInfo(
        PostgreSqlConnectionInfo.fromMap(map),
      ),
    'SqlConnectionInfo' =>
      ProjectArgsSourceConnectionInfoUnionAsSqlConnectionInfo(
        SqlConnectionInfo.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ProjectArgsSourceConnectionInfoUnion discriminator',
    ),
  };
}

final class const ProjectArgsSourceConnectionInfoUnionAsMiSqlConnectionInfo(
  final MiSqlConnectionInfo value,
) extends ProjectArgsSourceConnectionInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MiSqlConnectionInfo',
    ...value.toMap(),
  };
}

final class const ProjectArgsSourceConnectionInfoUnionAsMongoDbConnectionInfo(
  final MongoDbConnectionInfo value,
) extends ProjectArgsSourceConnectionInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MongoDbConnectionInfo',
    ...value.toMap(),
  };
}

final class const ProjectArgsSourceConnectionInfoUnionAsMySqlConnectionInfo(
  final MySqlConnectionInfo value,
) extends ProjectArgsSourceConnectionInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MySqlConnectionInfo',
    ...value.toMap(),
  };
}

final class const ProjectArgsSourceConnectionInfoUnionAsOracleConnectionInfo(
  final OracleConnectionInfo value,
) extends ProjectArgsSourceConnectionInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleConnectionInfo',
    ...value.toMap(),
  };
}

final class const ProjectArgsSourceConnectionInfoUnionAsPostgreSqlConnectionInfo(
  final PostgreSqlConnectionInfo value,
) extends ProjectArgsSourceConnectionInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'PostgreSqlConnectionInfo',
    ...value.toMap(),
  };
}

final class const ProjectArgsSourceConnectionInfoUnionAsSqlConnectionInfo(
  final SqlConnectionInfo value,
) extends ProjectArgsSourceConnectionInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SqlConnectionInfo',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'type' wire property.
sealed class ProjectArgsTargetConnectionInfoUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ProjectArgsTargetConnectionInfoUnion item => item,
    MiSqlConnectionInfo item =>
      ProjectArgsTargetConnectionInfoUnionAsMiSqlConnectionInfo(item),
    MongoDbConnectionInfo item =>
      ProjectArgsTargetConnectionInfoUnionAsMongoDbConnectionInfo(item),
    MySqlConnectionInfo item =>
      ProjectArgsTargetConnectionInfoUnionAsMySqlConnectionInfo(item),
    OracleConnectionInfo item =>
      ProjectArgsTargetConnectionInfoUnionAsOracleConnectionInfo(item),
    PostgreSqlConnectionInfo item =>
      ProjectArgsTargetConnectionInfoUnionAsPostgreSqlConnectionInfo(item),
    SqlConnectionInfo item =>
      ProjectArgsTargetConnectionInfoUnionAsSqlConnectionInfo(item),
    Map map => pulumi.decodeObject(
      map,
      ProjectArgsTargetConnectionInfoUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ProjectArgsTargetConnectionInfoUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'MiSqlConnectionInfo' =>
      ProjectArgsTargetConnectionInfoUnionAsMiSqlConnectionInfo(
        MiSqlConnectionInfo.fromMap(map),
      ),
    'MongoDbConnectionInfo' =>
      ProjectArgsTargetConnectionInfoUnionAsMongoDbConnectionInfo(
        MongoDbConnectionInfo.fromMap(map),
      ),
    'MySqlConnectionInfo' =>
      ProjectArgsTargetConnectionInfoUnionAsMySqlConnectionInfo(
        MySqlConnectionInfo.fromMap(map),
      ),
    'OracleConnectionInfo' =>
      ProjectArgsTargetConnectionInfoUnionAsOracleConnectionInfo(
        OracleConnectionInfo.fromMap(map),
      ),
    'PostgreSqlConnectionInfo' =>
      ProjectArgsTargetConnectionInfoUnionAsPostgreSqlConnectionInfo(
        PostgreSqlConnectionInfo.fromMap(map),
      ),
    'SqlConnectionInfo' =>
      ProjectArgsTargetConnectionInfoUnionAsSqlConnectionInfo(
        SqlConnectionInfo.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ProjectArgsTargetConnectionInfoUnion discriminator',
    ),
  };
}

final class const ProjectArgsTargetConnectionInfoUnionAsMiSqlConnectionInfo(
  final MiSqlConnectionInfo value,
) extends ProjectArgsTargetConnectionInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MiSqlConnectionInfo',
    ...value.toMap(),
  };
}

final class const ProjectArgsTargetConnectionInfoUnionAsMongoDbConnectionInfo(
  final MongoDbConnectionInfo value,
) extends ProjectArgsTargetConnectionInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MongoDbConnectionInfo',
    ...value.toMap(),
  };
}

final class const ProjectArgsTargetConnectionInfoUnionAsMySqlConnectionInfo(
  final MySqlConnectionInfo value,
) extends ProjectArgsTargetConnectionInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MySqlConnectionInfo',
    ...value.toMap(),
  };
}

final class const ProjectArgsTargetConnectionInfoUnionAsOracleConnectionInfo(
  final OracleConnectionInfo value,
) extends ProjectArgsTargetConnectionInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleConnectionInfo',
    ...value.toMap(),
  };
}

final class const ProjectArgsTargetConnectionInfoUnionAsPostgreSqlConnectionInfo(
  final PostgreSqlConnectionInfo value,
) extends ProjectArgsTargetConnectionInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'PostgreSqlConnectionInfo',
    ...value.toMap(),
  };
}

final class const ProjectArgsTargetConnectionInfoUnionAsSqlConnectionInfo(
  final SqlConnectionInfo value,
) extends ProjectArgsTargetConnectionInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SqlConnectionInfo',
    ...value.toMap(),
  };
}
