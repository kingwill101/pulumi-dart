import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_active_directory_app_response.dart';
import 'database_info_response.dart';
import 'mi_sql_connection_info_response.dart';
import 'mongo_db_connection_info_response.dart';
import 'my_sql_connection_info_response.dart';
import 'oracle_connection_info_response.dart';
import 'postgre_sql_connection_info_response.dart';
import 'sql_connection_info_response.dart';
import 'system_data_response.dart';

/// Result data returned by getProject.
class const GetProjectResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Field that defines the Azure active directory application info, used to connect to the target Azure resource
  final AzureActiveDirectoryAppResponse? azureAuthenticationInfo,

  /// UTC Date and time when project was created
  final String? creationTime,

  /// List of DatabaseInfo
  final List<DatabaseInfoResponse>? databasesInfo,

  /// HTTP strong entity tag value. This is ignored if submitted.
  final String? etag,
  final String? id,
  final String? location,
  final String? name,

  /// The project's provisioning state
  final String? provisioningState,

  /// Information for connecting to source
  final dynamic sourceConnectionInfo,

  /// Source platform for the project
  final String? sourcePlatform,
  final SystemDataResponse? systemData,
  final Map<String, String>? tags,

  /// Information for connecting to target
  final dynamic targetConnectionInfo,

  /// Target platform for the project
  final String? targetPlatform,
  final String? type,
}) {
  /// Typed view of [sourceConnectionInfo].
  GetProjectResultSourceConnectionInfoUnion? get sourceConnectionInfoValue =>
      pulumi.decodeOptional(
        sourceConnectionInfo,
        GetProjectResultSourceConnectionInfoUnion.fromValue,
      );

  /// Typed view of [targetConnectionInfo].
  GetProjectResultTargetConnectionInfoUnion? get targetConnectionInfoValue =>
      pulumi.decodeOptional(
        targetConnectionInfo,
        GetProjectResultTargetConnectionInfoUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'azureAuthenticationInfo': ?azureAuthenticationInfo?.toMap(),
      'creationTime': ?creationTime,
      'databasesInfo': ?switch (databasesInfo) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<DatabaseInfoResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'etag': ?etag,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'sourceConnectionInfo': ?sourceConnectionInfo,
      'sourcePlatform': ?sourcePlatform,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'targetConnectionInfo': ?targetConnectionInfo,
      'targetPlatform': ?targetPlatform,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      azureAuthenticationInfo: pulumi.decodeNullableObject(
        map['azureAuthenticationInfo'],
        AzureActiveDirectoryAppResponse.fromMap,
      ),
      creationTime: pulumi.decodeOptional(
        map['creationTime'],
        pulumi.decodeString,
      ),
      databasesInfo: pulumi.decodeOptional(
        map['databasesInfo'],
        (value) => pulumi.decodeObjectList(value, DatabaseInfoResponse.fromMap),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sourceConnectionInfo: pulumi.decodeOptional(
        map['sourceConnectionInfo'],
        (value) => value,
      ),
      sourcePlatform: pulumi.decodeOptional(
        map['sourcePlatform'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      targetConnectionInfo: pulumi.decodeOptional(
        map['targetConnectionInfo'],
        (value) => value,
      ),
      targetPlatform: pulumi.decodeOptional(
        map['targetPlatform'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GetProjectResultSourceConnectionInfoUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetProjectResultSourceConnectionInfoUnion item => item,
    MiSqlConnectionInfoResponse item =>
      GetProjectResultSourceConnectionInfoUnionAsMiSqlConnectionInfoResponse(
        item,
      ),
    MongoDbConnectionInfoResponse item =>
      GetProjectResultSourceConnectionInfoUnionAsMongoDbConnectionInfoResponse(
        item,
      ),
    MySqlConnectionInfoResponse item =>
      GetProjectResultSourceConnectionInfoUnionAsMySqlConnectionInfoResponse(
        item,
      ),
    OracleConnectionInfoResponse item =>
      GetProjectResultSourceConnectionInfoUnionAsOracleConnectionInfoResponse(
        item,
      ),
    PostgreSqlConnectionInfoResponse item =>
      GetProjectResultSourceConnectionInfoUnionAsPostgreSqlConnectionInfoResponse(
        item,
      ),
    SqlConnectionInfoResponse item =>
      GetProjectResultSourceConnectionInfoUnionAsSqlConnectionInfoResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetProjectResultSourceConnectionInfoUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetProjectResultSourceConnectionInfoUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'MiSqlConnectionInfo' =>
      GetProjectResultSourceConnectionInfoUnionAsMiSqlConnectionInfoResponse(
        MiSqlConnectionInfoResponse.fromMap(map),
      ),
    'MongoDbConnectionInfo' =>
      GetProjectResultSourceConnectionInfoUnionAsMongoDbConnectionInfoResponse(
        MongoDbConnectionInfoResponse.fromMap(map),
      ),
    'MySqlConnectionInfo' =>
      GetProjectResultSourceConnectionInfoUnionAsMySqlConnectionInfoResponse(
        MySqlConnectionInfoResponse.fromMap(map),
      ),
    'OracleConnectionInfo' =>
      GetProjectResultSourceConnectionInfoUnionAsOracleConnectionInfoResponse(
        OracleConnectionInfoResponse.fromMap(map),
      ),
    'PostgreSqlConnectionInfo' =>
      GetProjectResultSourceConnectionInfoUnionAsPostgreSqlConnectionInfoResponse(
        PostgreSqlConnectionInfoResponse.fromMap(map),
      ),
    'SqlConnectionInfo' =>
      GetProjectResultSourceConnectionInfoUnionAsSqlConnectionInfoResponse(
        SqlConnectionInfoResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetProjectResultSourceConnectionInfoUnion discriminator',
    ),
  };
}

final class const GetProjectResultSourceConnectionInfoUnionAsMiSqlConnectionInfoResponse(
  final MiSqlConnectionInfoResponse value,
) extends GetProjectResultSourceConnectionInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MiSqlConnectionInfo',
    ...value.toMap(),
  };
}

final class const GetProjectResultSourceConnectionInfoUnionAsMongoDbConnectionInfoResponse(
  final MongoDbConnectionInfoResponse value,
) extends GetProjectResultSourceConnectionInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MongoDbConnectionInfo',
    ...value.toMap(),
  };
}

final class const GetProjectResultSourceConnectionInfoUnionAsMySqlConnectionInfoResponse(
  final MySqlConnectionInfoResponse value,
) extends GetProjectResultSourceConnectionInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MySqlConnectionInfo',
    ...value.toMap(),
  };
}

final class const GetProjectResultSourceConnectionInfoUnionAsOracleConnectionInfoResponse(
  final OracleConnectionInfoResponse value,
) extends GetProjectResultSourceConnectionInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleConnectionInfo',
    ...value.toMap(),
  };
}

final class const GetProjectResultSourceConnectionInfoUnionAsPostgreSqlConnectionInfoResponse(
  final PostgreSqlConnectionInfoResponse value,
) extends GetProjectResultSourceConnectionInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'PostgreSqlConnectionInfo',
    ...value.toMap(),
  };
}

final class const GetProjectResultSourceConnectionInfoUnionAsSqlConnectionInfoResponse(
  final SqlConnectionInfoResponse value,
) extends GetProjectResultSourceConnectionInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SqlConnectionInfo',
    ...value.toMap(),
  };
}

/// Typed variants selected by the 'type' wire property.
sealed class GetProjectResultTargetConnectionInfoUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetProjectResultTargetConnectionInfoUnion item => item,
    MiSqlConnectionInfoResponse item =>
      GetProjectResultTargetConnectionInfoUnionAsMiSqlConnectionInfoResponse(
        item,
      ),
    MongoDbConnectionInfoResponse item =>
      GetProjectResultTargetConnectionInfoUnionAsMongoDbConnectionInfoResponse(
        item,
      ),
    MySqlConnectionInfoResponse item =>
      GetProjectResultTargetConnectionInfoUnionAsMySqlConnectionInfoResponse(
        item,
      ),
    OracleConnectionInfoResponse item =>
      GetProjectResultTargetConnectionInfoUnionAsOracleConnectionInfoResponse(
        item,
      ),
    PostgreSqlConnectionInfoResponse item =>
      GetProjectResultTargetConnectionInfoUnionAsPostgreSqlConnectionInfoResponse(
        item,
      ),
    SqlConnectionInfoResponse item =>
      GetProjectResultTargetConnectionInfoUnionAsSqlConnectionInfoResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetProjectResultTargetConnectionInfoUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetProjectResultTargetConnectionInfoUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'MiSqlConnectionInfo' =>
      GetProjectResultTargetConnectionInfoUnionAsMiSqlConnectionInfoResponse(
        MiSqlConnectionInfoResponse.fromMap(map),
      ),
    'MongoDbConnectionInfo' =>
      GetProjectResultTargetConnectionInfoUnionAsMongoDbConnectionInfoResponse(
        MongoDbConnectionInfoResponse.fromMap(map),
      ),
    'MySqlConnectionInfo' =>
      GetProjectResultTargetConnectionInfoUnionAsMySqlConnectionInfoResponse(
        MySqlConnectionInfoResponse.fromMap(map),
      ),
    'OracleConnectionInfo' =>
      GetProjectResultTargetConnectionInfoUnionAsOracleConnectionInfoResponse(
        OracleConnectionInfoResponse.fromMap(map),
      ),
    'PostgreSqlConnectionInfo' =>
      GetProjectResultTargetConnectionInfoUnionAsPostgreSqlConnectionInfoResponse(
        PostgreSqlConnectionInfoResponse.fromMap(map),
      ),
    'SqlConnectionInfo' =>
      GetProjectResultTargetConnectionInfoUnionAsSqlConnectionInfoResponse(
        SqlConnectionInfoResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetProjectResultTargetConnectionInfoUnion discriminator',
    ),
  };
}

final class const GetProjectResultTargetConnectionInfoUnionAsMiSqlConnectionInfoResponse(
  final MiSqlConnectionInfoResponse value,
) extends GetProjectResultTargetConnectionInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MiSqlConnectionInfo',
    ...value.toMap(),
  };
}

final class const GetProjectResultTargetConnectionInfoUnionAsMongoDbConnectionInfoResponse(
  final MongoDbConnectionInfoResponse value,
) extends GetProjectResultTargetConnectionInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MongoDbConnectionInfo',
    ...value.toMap(),
  };
}

final class const GetProjectResultTargetConnectionInfoUnionAsMySqlConnectionInfoResponse(
  final MySqlConnectionInfoResponse value,
) extends GetProjectResultTargetConnectionInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'MySqlConnectionInfo',
    ...value.toMap(),
  };
}

final class const GetProjectResultTargetConnectionInfoUnionAsOracleConnectionInfoResponse(
  final OracleConnectionInfoResponse value,
) extends GetProjectResultTargetConnectionInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleConnectionInfo',
    ...value.toMap(),
  };
}

final class const GetProjectResultTargetConnectionInfoUnionAsPostgreSqlConnectionInfoResponse(
  final PostgreSqlConnectionInfoResponse value,
) extends GetProjectResultTargetConnectionInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'PostgreSqlConnectionInfo',
    ...value.toMap(),
  };
}

final class const GetProjectResultTargetConnectionInfoUnionAsSqlConnectionInfoResponse(
  final SqlConnectionInfoResponse value,
) extends GetProjectResultTargetConnectionInfoUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SqlConnectionInfo',
    ...value.toMap(),
  };
}
