// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EndpointOracleSettings({
  /// Set this attribute to `false` in order to use the Binary Reader to capture change data for an Amazon RDS for Oracle as the source.
  final pulumi.Input<bool?>? accessAlternateDirectly,

  /// Set this attribute to set up table-level supplemental logging for the Oracle database. This attribute enables PRIMARY KEY supplemental logging on all tables selected for a migration task.
  final pulumi.Input<bool?>? addSupplementalLogging,

  /// Set this attribute with `archivedLogDestId` in a primary/standby setup. This attribute is useful in the case of a switchover.
  final pulumi.Input<int?>? additionalArchivedLogDestId,

  /// Set this attribute to `true` to enable replication of Oracle tables containing columns that are nested tables or defined types.
  final pulumi.Input<bool?>? allowSelectedNestedTables,

  /// Specifies the ID of the destination for the archived redo logs. This value should be the same as a number in the destId column of the v$archived_log view.
  final pulumi.Input<int?>? archivedLogDestId,

  /// When this field is set to `true`, AWS DMS only accesses the archived redo logs.
  final pulumi.Input<bool?>? archivedLogsOnly,

  /// For an Oracle source endpoint, your Oracle Automatic Storage Management (ASM) password.
  final pulumi.Input<String?>? asmPassword,

  /// For an Oracle source endpoint, your ASM server address.
  final pulumi.Input<String?>? asmServer,

  /// For an Oracle source endpoint, your ASM user name.
  final pulumi.Input<String?>? asmUser,

  /// Authentication mechanism to access the Oracle source endpoint. Default is `password`. Valid values are `password` and `kerberos`.
  final pulumi.Input<String?>? authenticationMethod,

  /// Specifies whether the length of a character column is in bytes or in characters. Valid values are `default`, `char`, and `byte`.
  final pulumi.Input<String?>? charLengthSemantics,

  /// When `true`, converts timestamps with the timezone datatype to their UTC value.
  final pulumi.Input<bool?>? convertTimestampWithZoneToUtc,

  /// When set to `true`, this attribute helps to increase the commit rate on the Oracle target database by writing directly to tables and not writing a trail to database logs.
  final pulumi.Input<bool?>? directPathNoLog,

  /// When set to `true`, this attribute specifies a parallel load when useDirectPathFullLoad is set to true.
  final pulumi.Input<bool?>? directPathParallelLoad,

  /// Set this attribute to enable homogenous tablespace replication and create existing tables or indexes under the same tablespace on the target.
  final pulumi.Input<bool?>? enableHomogenousTablespace,

  /// Specifies the IDs of one more destinations for one or more archived redo logs. These IDs are the values of the destId column in the v$archived_log view.
  final pulumi.Input<List<int>?>? extraArchivedLogDestIds,

  /// When set to `true`, this attribute causes a task to fail if the actual size of an LOB column is greater than the specified lob_max_size.
  final pulumi.Input<bool?>? failTaskOnLobTruncation,

  /// Specifies the number scale.
  final pulumi.Input<int?>? numberDatatypeScale,

  /// The timeframe in minutes to check for open transactions for a CDC-only task. You can specify an integer value between 0 (the default) and 240 (the maximum).
  final pulumi.Input<int?>? openTransactionWindow,

  /// Set this string attribute to the required value in order to use the Binary Reader to capture change data for an Amazon RDS for Oracle as the source. This value specifies the default Oracle root used to access the redo logs.
  final pulumi.Input<String?>? oraclePathPrefix,

  /// Set this attribute to change the number of threads that DMS configures to perform a change data capture (CDC) load using Oracle Automatic Storage Management (ASM). You can specify an integer value between 2 (the default) and 8 (the maximum).
  final pulumi.Input<int?>? parallelAsmReadThreads,

  /// Set this attribute to change the number of read-ahead blocks that DMS configures to perform a change data capture (CDC) load using Oracle Automatic Storage Management (ASM). You can specify an integer value between 1000 (the default) and 200,000 (the maximum).
  final pulumi.Input<int?>? readAheadBlocks,

  /// When set to `true`, this attribute supports tablespace replication.
  final pulumi.Input<bool?>? readTableSpaceName,

  /// Set this attribute to `true` in order to use the Binary Reader to capture change data for an Amazon RDS for Oracle as the source. This setting tells DMS instance to replace the default Oracle root with the specified `usePathPrefix` setting to access the redo logs.
  final pulumi.Input<bool?>? replacePathPrefix,

  /// Specifies the number of seconds that the system waits before resending a query.
  final pulumi.Input<int?>? retryInterval,

  /// Required only if your Oracle endpoint uses Automatic Storage Management (ASM). The full ARN of the IAM role that specifies AWS DMS as the trusted entity and grants the required permissions to access the `secretsManagerOracleAsmSecretId`.
  final pulumi.Input<String?>? secretsManagerOracleAsmAccessRoleArn,

  /// Required only if your Oracle endpoint uses Automatic Storage Management (ASM). The full ARN, partial ARN, or friendly name of the secret that contains the Oracle ASM connection details for the Oracle endpoint.
  final pulumi.Input<String?>? secretsManagerOracleAsmSecretId,

  /// For an Oracle source endpoint, the transparent data encryption (TDE) password required by AWM DMS to access Oracle redo logs encrypted by TDE using Binary Reader.
  final pulumi.Input<String?>? securityDbEncryption,

  /// For an Oracle source endpoint, the name of a key used for the transparent data encryption (TDE) of the columns and tablespaces in an Oracle source database that is encrypted using TDE.
  final pulumi.Input<String?>? securityDbEncryptionName,

  /// Use this attribute to convert SDO_GEOMETRY to GEOJSON format. By default, DMS calls the SDO2GEOJSON custom function if present and accessible.
  final pulumi.Input<String?>? spatialDataOptionToGeoJsonFunctionName,

  /// Use this attribute to specify a time in minutes for the delay in standby sync. If the source is an Oracle Active Data Guard standby database, use this attribute to specify the time lag between primary and standby databases.
  final pulumi.Input<int?>? standbyDelayTime,

  /// Use this attribute to trim data on CHAR and NCHAR data types during migration. The default value is `true`.
  final pulumi.Input<bool?>? trimSpaceInChar,

  /// Set this attribute to `true` in order to use the Binary Reader to capture change data for an Amazon RDS for Oracle as the source. This tells the DMS instance to use any specified prefix replacement to access all online redo logs.
  final pulumi.Input<bool?>? useAlternateFolderForOnline,

  /// Set this attribute to `true` to capture change data using the Binary Reader utility. Set `useLogminerReader` to `false` to set this attribute to `true`.
  final pulumi.Input<bool?>? useBfile,

  /// Set this attribute to `true` to have AWS DMS use a direct path full load. Specify this value to use the direct path protocol in the Oracle Call Interface (OCI).
  final pulumi.Input<bool?>? useDirectPathFullLoad,

  /// Set this attribute to `true` to capture change data using the Oracle LogMiner utility (the default). Set this attribute to `false` if you want to access the redo logs as a binary file.
  final pulumi.Input<bool?>? useLogminerReader,

  /// Set this string attribute to the required value in order to use the Binary Reader to capture change data for an Amazon RDS for Oracle as the source. This value specifies the path prefix used to replace the default Oracle root to access the redo logs.
  final pulumi.Input<String?>? usePathPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessAlternateDirectly': ?accessAlternateDirectly,
      'addSupplementalLogging': ?addSupplementalLogging,
      'additionalArchivedLogDestId': ?additionalArchivedLogDestId,
      'allowSelectedNestedTables': ?allowSelectedNestedTables,
      'archivedLogDestId': ?archivedLogDestId,
      'archivedLogsOnly': ?archivedLogsOnly,
      'asmPassword': ?asmPassword,
      'asmServer': ?asmServer,
      'asmUser': ?asmUser,
      'authenticationMethod': ?authenticationMethod,
      'charLengthSemantics': ?charLengthSemantics,
      'convertTimestampWithZoneToUtc': ?convertTimestampWithZoneToUtc,
      'directPathNoLog': ?directPathNoLog,
      'directPathParallelLoad': ?directPathParallelLoad,
      'enableHomogenousTablespace': ?enableHomogenousTablespace,
      'extraArchivedLogDestIds': ?extraArchivedLogDestIds,
      'failTaskOnLobTruncation': ?failTaskOnLobTruncation,
      'numberDatatypeScale': ?numberDatatypeScale,
      'openTransactionWindow': ?openTransactionWindow,
      'oraclePathPrefix': ?oraclePathPrefix,
      'parallelAsmReadThreads': ?parallelAsmReadThreads,
      'readAheadBlocks': ?readAheadBlocks,
      'readTableSpaceName': ?readTableSpaceName,
      'replacePathPrefix': ?replacePathPrefix,
      'retryInterval': ?retryInterval,
      'secretsManagerOracleAsmAccessRoleArn':
          ?secretsManagerOracleAsmAccessRoleArn,
      'secretsManagerOracleAsmSecretId': ?secretsManagerOracleAsmSecretId,
      'securityDbEncryption': ?securityDbEncryption,
      'securityDbEncryptionName': ?securityDbEncryptionName,
      'spatialDataOptionToGeoJsonFunctionName':
          ?spatialDataOptionToGeoJsonFunctionName,
      'standbyDelayTime': ?standbyDelayTime,
      'trimSpaceInChar': ?trimSpaceInChar,
      'useAlternateFolderForOnline': ?useAlternateFolderForOnline,
      'useBfile': ?useBfile,
      'useDirectPathFullLoad': ?useDirectPathFullLoad,
      'useLogminerReader': ?useLogminerReader,
      'usePathPrefix': ?usePathPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessAlternateDirectly: pulumi.decodeOptionalInput(
        map['accessAlternateDirectly'],
        pulumi.decodeBool,
      ),
      addSupplementalLogging: pulumi.decodeOptionalInput(
        map['addSupplementalLogging'],
        pulumi.decodeBool,
      ),
      additionalArchivedLogDestId: pulumi.decodeOptionalInput(
        map['additionalArchivedLogDestId'],
        pulumi.decodeInt,
      ),
      allowSelectedNestedTables: pulumi.decodeOptionalInput(
        map['allowSelectedNestedTables'],
        pulumi.decodeBool,
      ),
      archivedLogDestId: pulumi.decodeOptionalInput(
        map['archivedLogDestId'],
        pulumi.decodeInt,
      ),
      archivedLogsOnly: pulumi.decodeOptionalInput(
        map['archivedLogsOnly'],
        pulumi.decodeBool,
      ),
      asmPassword: pulumi.decodeOptionalInput(
        map['asmPassword'],
        pulumi.decodeString,
      ),
      asmServer: pulumi.decodeOptionalInput(
        map['asmServer'],
        pulumi.decodeString,
      ),
      asmUser: pulumi.decodeOptionalInput(map['asmUser'], pulumi.decodeString),
      authenticationMethod: pulumi.decodeOptionalInput(
        map['authenticationMethod'],
        pulumi.decodeString,
      ),
      charLengthSemantics: pulumi.decodeOptionalInput(
        map['charLengthSemantics'],
        pulumi.decodeString,
      ),
      convertTimestampWithZoneToUtc: pulumi.decodeOptionalInput(
        map['convertTimestampWithZoneToUtc'],
        pulumi.decodeBool,
      ),
      directPathNoLog: pulumi.decodeOptionalInput(
        map['directPathNoLog'],
        pulumi.decodeBool,
      ),
      directPathParallelLoad: pulumi.decodeOptionalInput(
        map['directPathParallelLoad'],
        pulumi.decodeBool,
      ),
      enableHomogenousTablespace: pulumi.decodeOptionalInput(
        map['enableHomogenousTablespace'],
        pulumi.decodeBool,
      ),
      extraArchivedLogDestIds: pulumi.decodeOptionalInput(
        map['extraArchivedLogDestIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      failTaskOnLobTruncation: pulumi.decodeOptionalInput(
        map['failTaskOnLobTruncation'],
        pulumi.decodeBool,
      ),
      numberDatatypeScale: pulumi.decodeOptionalInput(
        map['numberDatatypeScale'],
        pulumi.decodeInt,
      ),
      openTransactionWindow: pulumi.decodeOptionalInput(
        map['openTransactionWindow'],
        pulumi.decodeInt,
      ),
      oraclePathPrefix: pulumi.decodeOptionalInput(
        map['oraclePathPrefix'],
        pulumi.decodeString,
      ),
      parallelAsmReadThreads: pulumi.decodeOptionalInput(
        map['parallelAsmReadThreads'],
        pulumi.decodeInt,
      ),
      readAheadBlocks: pulumi.decodeOptionalInput(
        map['readAheadBlocks'],
        pulumi.decodeInt,
      ),
      readTableSpaceName: pulumi.decodeOptionalInput(
        map['readTableSpaceName'],
        pulumi.decodeBool,
      ),
      replacePathPrefix: pulumi.decodeOptionalInput(
        map['replacePathPrefix'],
        pulumi.decodeBool,
      ),
      retryInterval: pulumi.decodeOptionalInput(
        map['retryInterval'],
        pulumi.decodeInt,
      ),
      secretsManagerOracleAsmAccessRoleArn: pulumi.decodeOptionalInput(
        map['secretsManagerOracleAsmAccessRoleArn'],
        pulumi.decodeString,
      ),
      secretsManagerOracleAsmSecretId: pulumi.decodeOptionalInput(
        map['secretsManagerOracleAsmSecretId'],
        pulumi.decodeString,
      ),
      securityDbEncryption: pulumi.decodeOptionalInput(
        map['securityDbEncryption'],
        pulumi.decodeString,
      ),
      securityDbEncryptionName: pulumi.decodeOptionalInput(
        map['securityDbEncryptionName'],
        pulumi.decodeString,
      ),
      spatialDataOptionToGeoJsonFunctionName: pulumi.decodeOptionalInput(
        map['spatialDataOptionToGeoJsonFunctionName'],
        pulumi.decodeString,
      ),
      standbyDelayTime: pulumi.decodeOptionalInput(
        map['standbyDelayTime'],
        pulumi.decodeInt,
      ),
      trimSpaceInChar: pulumi.decodeOptionalInput(
        map['trimSpaceInChar'],
        pulumi.decodeBool,
      ),
      useAlternateFolderForOnline: pulumi.decodeOptionalInput(
        map['useAlternateFolderForOnline'],
        pulumi.decodeBool,
      ),
      useBfile: pulumi.decodeOptionalInput(map['useBfile'], pulumi.decodeBool),
      useDirectPathFullLoad: pulumi.decodeOptionalInput(
        map['useDirectPathFullLoad'],
        pulumi.decodeBool,
      ),
      useLogminerReader: pulumi.decodeOptionalInput(
        map['useLogminerReader'],
        pulumi.decodeBool,
      ),
      usePathPrefix: pulumi.decodeOptionalInput(
        map['usePathPrefix'],
        pulumi.decodeString,
      ),
    );
  }
}
