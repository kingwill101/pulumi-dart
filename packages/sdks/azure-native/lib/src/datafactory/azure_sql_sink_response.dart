// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sql_upsert_settings_response.dart';

/// A copy activity Azure SQL sink.
class const AzureSqlSinkResponse({
  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// The maximum concurrent connection count for the sink data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// SQL pre-copy script. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? preCopyScript,

  /// Sink retry count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sinkRetryCount,

  /// Sink retry wait. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? sinkRetryWait,

  /// SQL writer stored procedure name. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? sqlWriterStoredProcedureName,

  /// SQL writer table type. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? sqlWriterTableType,

  /// Whether to use table lock during bulk copy. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? sqlWriterUseTableLock,

  /// SQL stored procedure parameters.
  final pulumi.Input<dynamic>? storedProcedureParameters,

  /// The stored procedure parameter name of the table type. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? storedProcedureTableTypeParameterName,

  /// The option to handle sink table, such as autoCreate. For now only 'autoCreate' value is supported. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? tableOption,

  /// Copy sink type.
  /// Expected value is 'AzureSqlSink'.
  required final pulumi.Input<String> type,

  /// SQL upsert settings.
  final pulumi.Input<SqlUpsertSettingsResponse?>? upsertSettings,

  /// Write batch size. Type: integer (or Expression with resultType integer), minimum: 0.
  final pulumi.Input<dynamic>? writeBatchSize,

  /// Write batch timeout. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? writeBatchTimeout,

  /// Write behavior when copying data into Azure SQL. Type: SqlWriteBehaviorEnum (or Expression with resultType SqlWriteBehaviorEnum)
  final pulumi.Input<dynamic>? writeBehavior,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableMetricsCollection': ?disableMetricsCollection,
      'maxConcurrentConnections': ?maxConcurrentConnections,
      'preCopyScript': ?preCopyScript,
      'sinkRetryCount': ?sinkRetryCount,
      'sinkRetryWait': ?sinkRetryWait,
      'sqlWriterStoredProcedureName': ?sqlWriterStoredProcedureName,
      'sqlWriterTableType': ?sqlWriterTableType,
      'sqlWriterUseTableLock': ?sqlWriterUseTableLock,
      'storedProcedureParameters': ?storedProcedureParameters,
      'storedProcedureTableTypeParameterName':
          ?storedProcedureTableTypeParameterName,
      'tableOption': ?tableOption,
      'type': type,
      'upsertSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SqlUpsertSettingsResponse,
            Map<String, dynamic>
          >(upsertSettings, (value) => value.toMap()),
      'writeBatchSize': ?writeBatchSize,
      'writeBatchTimeout': ?writeBatchTimeout,
      'writeBehavior': ?writeBehavior,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableMetricsCollection: pulumi.decodeOptionalInput(
        map['disableMetricsCollection'],
        (value) => value,
      ),
      maxConcurrentConnections: pulumi.decodeOptionalInput(
        map['maxConcurrentConnections'],
        (value) => value,
      ),
      preCopyScript: pulumi.decodeOptionalInput(
        map['preCopyScript'],
        (value) => value,
      ),
      sinkRetryCount: pulumi.decodeOptionalInput(
        map['sinkRetryCount'],
        (value) => value,
      ),
      sinkRetryWait: pulumi.decodeOptionalInput(
        map['sinkRetryWait'],
        (value) => value,
      ),
      sqlWriterStoredProcedureName: pulumi.decodeOptionalInput(
        map['sqlWriterStoredProcedureName'],
        (value) => value,
      ),
      sqlWriterTableType: pulumi.decodeOptionalInput(
        map['sqlWriterTableType'],
        (value) => value,
      ),
      sqlWriterUseTableLock: pulumi.decodeOptionalInput(
        map['sqlWriterUseTableLock'],
        (value) => value,
      ),
      storedProcedureParameters: pulumi.decodeOptionalInput(
        map['storedProcedureParameters'],
        (value) => value,
      ),
      storedProcedureTableTypeParameterName: pulumi.decodeOptionalInput(
        map['storedProcedureTableTypeParameterName'],
        (value) => value,
      ),
      tableOption: pulumi.decodeOptionalInput(
        map['tableOption'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      upsertSettings: pulumi.decodeOptionalObjectInput(
        map['upsertSettings'],
        SqlUpsertSettingsResponse.fromMap,
      ),
      writeBatchSize: pulumi.decodeOptionalInput(
        map['writeBatchSize'],
        (value) => value,
      ),
      writeBatchTimeout: pulumi.decodeOptionalInput(
        map['writeBatchTimeout'],
        (value) => value,
      ),
      writeBehavior: pulumi.decodeOptionalInput(
        map['writeBehavior'],
        (value) => value,
      ),
    );
  }
}
