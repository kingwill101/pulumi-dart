// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_postgre_sql_sink_upsert_settings_response.dart';

/// A copy activity Azure Database for PostgreSQL sink.
class const AzurePostgreSqlSinkResponse({
  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// The maximum concurrent connection count for the sink data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// A query to execute before starting the copy. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? preCopyScript,

  /// Sink retry count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sinkRetryCount,

  /// Sink retry wait. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? sinkRetryWait,

  /// Copy sink type.
  /// Expected value is 'AzurePostgreSqlSink'.
  required final pulumi.Input<String> type,

  /// Azure Database for PostgreSQL upsert option settings
  final pulumi.Input<AzurePostgreSqlSinkUpsertSettingsResponse?>?
  upsertSettings,

  /// Write batch size. Type: integer (or Expression with resultType integer), minimum: 0.
  final pulumi.Input<dynamic>? writeBatchSize,

  /// Write batch timeout. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? writeBatchTimeout,

  /// The write behavior for the operation. Default is Bulk Insert.
  final pulumi.Input<String?>? writeMethod,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableMetricsCollection': ?disableMetricsCollection,
      'maxConcurrentConnections': ?maxConcurrentConnections,
      'preCopyScript': ?preCopyScript,
      'sinkRetryCount': ?sinkRetryCount,
      'sinkRetryWait': ?sinkRetryWait,
      'type': type,
      'upsertSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AzurePostgreSqlSinkUpsertSettingsResponse,
            Map<String, dynamic>
          >(upsertSettings, (value) => value.toMap()),
      'writeBatchSize': ?writeBatchSize,
      'writeBatchTimeout': ?writeBatchTimeout,
      'writeMethod': ?writeMethod,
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
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      upsertSettings: pulumi.decodeOptionalObjectInput(
        map['upsertSettings'],
        AzurePostgreSqlSinkUpsertSettingsResponse.fromMap,
      ),
      writeBatchSize: pulumi.decodeOptionalInput(
        map['writeBatchSize'],
        (value) => value,
      ),
      writeBatchTimeout: pulumi.decodeOptionalInput(
        map['writeBatchTimeout'],
        (value) => value,
      ),
      writeMethod: pulumi.decodeOptionalInput(
        map['writeMethod'],
        pulumi.decodeString,
      ),
    );
  }
}
