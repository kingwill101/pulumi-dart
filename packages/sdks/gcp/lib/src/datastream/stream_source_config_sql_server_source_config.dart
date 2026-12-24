// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_source_config_sql_server_source_config_exclude_objects.dart';
import 'stream_source_config_sql_server_source_config_include_objects.dart';

class const StreamSourceConfigSqlServerSourceConfig({
  /// CDC reader reads from change tables.
  final pulumi.Input<Map<String, dynamic>?>? changeTables,

  /// SQL Server objects to exclude from the stream.
  /// Structure is documented below.
  final pulumi.Input<StreamSourceConfigSqlServerSourceConfigExcludeObjects?>?
  excludeObjects,

  /// SQL Server objects to retrieve from the source.
  /// Structure is documented below.
  final pulumi.Input<StreamSourceConfigSqlServerSourceConfigIncludeObjects?>?
  includeObjects,

  /// Max concurrent backfill tasks.
  final pulumi.Input<int?>? maxConcurrentBackfillTasks,

  /// Max concurrent CDC tasks.
  final pulumi.Input<int?>? maxConcurrentCdcTasks,

  /// CDC reader reads from transaction logs.
  final pulumi.Input<Map<String, dynamic>?>? transactionLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'changeTables': ?changeTables,
      'excludeObjects':
          ?pulumi.Input.mapOptionalInputValue<
            StreamSourceConfigSqlServerSourceConfigExcludeObjects,
            Map<String, dynamic>
          >(excludeObjects, (value) => value.toMap()),
      'includeObjects':
          ?pulumi.Input.mapOptionalInputValue<
            StreamSourceConfigSqlServerSourceConfigIncludeObjects,
            Map<String, dynamic>
          >(includeObjects, (value) => value.toMap()),
      'maxConcurrentBackfillTasks': ?maxConcurrentBackfillTasks,
      'maxConcurrentCdcTasks': ?maxConcurrentCdcTasks,
      'transactionLogs': ?transactionLogs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      changeTables: pulumi.decodeOptionalInput(
        map['changeTables'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      excludeObjects: pulumi.decodeOptionalObjectInput(
        map['excludeObjects'],
        StreamSourceConfigSqlServerSourceConfigExcludeObjects.fromMap,
      ),
      includeObjects: pulumi.decodeOptionalObjectInput(
        map['includeObjects'],
        StreamSourceConfigSqlServerSourceConfigIncludeObjects.fromMap,
      ),
      maxConcurrentBackfillTasks: pulumi.decodeOptionalInput(
        map['maxConcurrentBackfillTasks'],
        pulumi.decodeInt,
      ),
      maxConcurrentCdcTasks: pulumi.decodeOptionalInput(
        map['maxConcurrentCdcTasks'],
        pulumi.decodeInt,
      ),
      transactionLogs: pulumi.decodeOptionalInput(
        map['transactionLogs'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
