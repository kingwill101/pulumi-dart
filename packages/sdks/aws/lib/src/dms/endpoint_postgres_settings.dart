// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointPostgresSettings({
  /// For use with change data capture (CDC) only, this attribute has AWS DMS bypass foreign keys and user triggers to reduce the time it takes to bulk load data.
  final pulumi.Input<String?>? afterConnectScript,

  /// Specifies the authentication method. Valid values: `password`, `iam`.
  final pulumi.Input<String?>? authenticationMethod,

  /// The Babelfish for Aurora PostgreSQL database name for the endpoint.
  final pulumi.Input<String?>? babelfishDatabaseName,

  /// To capture DDL events, AWS DMS creates various artifacts in the PostgreSQL database when the task starts.
  final pulumi.Input<bool?>? captureDdls,

  /// Specifies the default behavior of the replication's handling of PostgreSQL- compatible endpoints that require some additional configuration, such as Babelfish endpoints.
  final pulumi.Input<String?>? databaseMode,

  /// Sets the schema in which the operational DDL database artifacts are created. Default is `public`.
  final pulumi.Input<String?>? ddlArtifactsSchema,

  /// Sets the client statement timeout for the PostgreSQL instance, in seconds. Default value is `60`.
  final pulumi.Input<int?>? executeTimeout,

  /// When set to `true`, this value causes a task to fail if the actual size of a LOB column is greater than the specified `LobMaxSize`. Default is `false`.
  final pulumi.Input<bool?>? failTasksOnLobTruncation,

  /// The write-ahead log (WAL) heartbeat feature mimics a dummy transaction. By doing this, it prevents idle logical replication slots from holding onto old WAL logs, which can result in storage full situations on the source.
  final pulumi.Input<bool?>? heartbeatEnable,

  /// Sets the WAL heartbeat frequency (in minutes). Default value is `5`.
  final pulumi.Input<int?>? heartbeatFrequency,

  /// Sets the schema in which the heartbeat artifacts are created. Default value is `public`.
  final pulumi.Input<String?>? heartbeatSchema,

  /// You can use PostgreSQL endpoint settings to map a boolean as a boolean from your PostgreSQL source to a Amazon Redshift target. Default value is `false`.
  final pulumi.Input<bool?>? mapBooleanAsBoolean,

  /// Optional When true, DMS migrates JSONB values as CLOB.
  final pulumi.Input<bool?>? mapJsonbAsClob,

  /// Specifies how DMS maps LONG VARCHAR values. Valid values are `wstring`, `clob`, and `nclob`.
  final pulumi.Input<String?>? mapLongVarcharAs,

  /// Specifies the maximum size (in KB) of any `.csv` file used to transfer data to PostgreSQL. Default is `32,768 KB`.
  final pulumi.Input<int?>? maxFileSize,

  /// Specifies the plugin to use to create a replication slot. Valid values: `pglogical`, `test-decoding`.
  final pulumi.Input<String?>? pluginName,

  /// Specifies the IAM role to use to authenticate the connection.
  final pulumi.Input<String?>? serviceAccessRoleArn,

  /// Sets the name of a previously created logical replication slot for a CDC load of the PostgreSQL source instance.
  final pulumi.Input<String?>? slotName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'afterConnectScript': ?afterConnectScript,
      'authenticationMethod': ?authenticationMethod,
      'babelfishDatabaseName': ?babelfishDatabaseName,
      'captureDdls': ?captureDdls,
      'databaseMode': ?databaseMode,
      'ddlArtifactsSchema': ?ddlArtifactsSchema,
      'executeTimeout': ?executeTimeout,
      'failTasksOnLobTruncation': ?failTasksOnLobTruncation,
      'heartbeatEnable': ?heartbeatEnable,
      'heartbeatFrequency': ?heartbeatFrequency,
      'heartbeatSchema': ?heartbeatSchema,
      'mapBooleanAsBoolean': ?mapBooleanAsBoolean,
      'mapJsonbAsClob': ?mapJsonbAsClob,
      'mapLongVarcharAs': ?mapLongVarcharAs,
      'maxFileSize': ?maxFileSize,
      'pluginName': ?pluginName,
      'serviceAccessRoleArn': ?serviceAccessRoleArn,
      'slotName': ?slotName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      afterConnectScript: pulumi.decodeOptionalInput(
        map['afterConnectScript'],
        pulumi.decodeString,
      ),
      authenticationMethod: pulumi.decodeOptionalInput(
        map['authenticationMethod'],
        pulumi.decodeString,
      ),
      babelfishDatabaseName: pulumi.decodeOptionalInput(
        map['babelfishDatabaseName'],
        pulumi.decodeString,
      ),
      captureDdls: pulumi.decodeOptionalInput(
        map['captureDdls'],
        pulumi.decodeBool,
      ),
      databaseMode: pulumi.decodeOptionalInput(
        map['databaseMode'],
        pulumi.decodeString,
      ),
      ddlArtifactsSchema: pulumi.decodeOptionalInput(
        map['ddlArtifactsSchema'],
        pulumi.decodeString,
      ),
      executeTimeout: pulumi.decodeOptionalInput(
        map['executeTimeout'],
        pulumi.decodeInt,
      ),
      failTasksOnLobTruncation: pulumi.decodeOptionalInput(
        map['failTasksOnLobTruncation'],
        pulumi.decodeBool,
      ),
      heartbeatEnable: pulumi.decodeOptionalInput(
        map['heartbeatEnable'],
        pulumi.decodeBool,
      ),
      heartbeatFrequency: pulumi.decodeOptionalInput(
        map['heartbeatFrequency'],
        pulumi.decodeInt,
      ),
      heartbeatSchema: pulumi.decodeOptionalInput(
        map['heartbeatSchema'],
        pulumi.decodeString,
      ),
      mapBooleanAsBoolean: pulumi.decodeOptionalInput(
        map['mapBooleanAsBoolean'],
        pulumi.decodeBool,
      ),
      mapJsonbAsClob: pulumi.decodeOptionalInput(
        map['mapJsonbAsClob'],
        pulumi.decodeBool,
      ),
      mapLongVarcharAs: pulumi.decodeOptionalInput(
        map['mapLongVarcharAs'],
        pulumi.decodeString,
      ),
      maxFileSize: pulumi.decodeOptionalInput(
        map['maxFileSize'],
        pulumi.decodeInt,
      ),
      pluginName: pulumi.decodeOptionalInput(
        map['pluginName'],
        pulumi.decodeString,
      ),
      serviceAccessRoleArn: pulumi.decodeOptionalInput(
        map['serviceAccessRoleArn'],
        pulumi.decodeString,
      ),
      slotName: pulumi.decodeOptionalInput(
        map['slotName'],
        pulumi.decodeString,
      ),
    );
  }
}
