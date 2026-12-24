// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dwcopy_command_settings_response.dart';
import 'polybase_settings_response.dart';
import 'sql_dwupsert_settings_response.dart';

/// A copy activity SQL Data Warehouse sink.
class const SqlDWSinkResponse({
  /// Indicates to use Copy Command to copy data into SQL Data Warehouse. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? allowCopyCommand,

  /// Indicates to use PolyBase to copy data into SQL Data Warehouse when applicable. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? allowPolyBase,

  /// Specifies Copy Command related settings when allowCopyCommand is true.
  final pulumi.Input<DWCopyCommandSettingsResponse?>? copyCommandSettings,

  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// The maximum concurrent connection count for the sink data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// Specifies PolyBase-related settings when allowPolyBase is true.
  final pulumi.Input<PolybaseSettingsResponse?>? polyBaseSettings,

  /// SQL pre-copy script. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? preCopyScript,

  /// Sink retry count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sinkRetryCount,

  /// Sink retry wait. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? sinkRetryWait,

  /// Whether to use table lock during bulk copy. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? sqlWriterUseTableLock,

  /// The option to handle sink table, such as autoCreate. For now only 'autoCreate' value is supported. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? tableOption,

  /// Copy sink type.
  /// Expected value is 'SqlDWSink'.
  required final pulumi.Input<String> type,

  /// SQL DW upsert settings.
  final pulumi.Input<SqlDWUpsertSettingsResponse?>? upsertSettings,

  /// Write batch size. Type: integer (or Expression with resultType integer), minimum: 0.
  final pulumi.Input<dynamic>? writeBatchSize,

  /// Write batch timeout. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? writeBatchTimeout,

  /// Write behavior when copying data into azure SQL DW. Type: SqlDWWriteBehaviorEnum (or Expression with resultType SqlDWWriteBehaviorEnum)
  final pulumi.Input<dynamic>? writeBehavior,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowCopyCommand': ?allowCopyCommand,
      'allowPolyBase': ?allowPolyBase,
      'copyCommandSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DWCopyCommandSettingsResponse,
            Map<String, dynamic>
          >(copyCommandSettings, (value) => value.toMap()),
      'disableMetricsCollection': ?disableMetricsCollection,
      'maxConcurrentConnections': ?maxConcurrentConnections,
      'polyBaseSettings':
          ?pulumi.Input.mapOptionalInputValue<
            PolybaseSettingsResponse,
            Map<String, dynamic>
          >(polyBaseSettings, (value) => value.toMap()),
      'preCopyScript': ?preCopyScript,
      'sinkRetryCount': ?sinkRetryCount,
      'sinkRetryWait': ?sinkRetryWait,
      'sqlWriterUseTableLock': ?sqlWriterUseTableLock,
      'tableOption': ?tableOption,
      'type': type,
      'upsertSettings':
          ?pulumi.Input.mapOptionalInputValue<
            SqlDWUpsertSettingsResponse,
            Map<String, dynamic>
          >(upsertSettings, (value) => value.toMap()),
      'writeBatchSize': ?writeBatchSize,
      'writeBatchTimeout': ?writeBatchTimeout,
      'writeBehavior': ?writeBehavior,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowCopyCommand: pulumi.decodeOptionalInput(
        map['allowCopyCommand'],
        (value) => value,
      ),
      allowPolyBase: pulumi.decodeOptionalInput(
        map['allowPolyBase'],
        (value) => value,
      ),
      copyCommandSettings: pulumi.decodeOptionalObjectInput(
        map['copyCommandSettings'],
        DWCopyCommandSettingsResponse.fromMap,
      ),
      disableMetricsCollection: pulumi.decodeOptionalInput(
        map['disableMetricsCollection'],
        (value) => value,
      ),
      maxConcurrentConnections: pulumi.decodeOptionalInput(
        map['maxConcurrentConnections'],
        (value) => value,
      ),
      polyBaseSettings: pulumi.decodeOptionalObjectInput(
        map['polyBaseSettings'],
        PolybaseSettingsResponse.fromMap,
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
      sqlWriterUseTableLock: pulumi.decodeOptionalInput(
        map['sqlWriterUseTableLock'],
        (value) => value,
      ),
      tableOption: pulumi.decodeOptionalInput(
        map['tableOption'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      upsertSettings: pulumi.decodeOptionalObjectInput(
        map['upsertSettings'],
        SqlDWUpsertSettingsResponse.fromMap,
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
