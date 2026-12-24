// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mysql_rdbms.dart';

/// MySQL source configuration
class const MysqlSourceConfig({
  /// MySQL objects to exclude from the stream.
  final pulumi.Input<MysqlRdbms?>? excludeObjects,

  /// MySQL objects to retrieve from the source.
  final pulumi.Input<MysqlRdbms?>? includeObjects,

  /// Maximum number of concurrent backfill tasks. The number should be non negative. If not set (or set to 0), the system's default value will be used.
  final pulumi.Input<int?>? maxConcurrentBackfillTasks,

  /// Maximum number of concurrent CDC tasks. The number should be non negative. If not set (or set to 0), the system's default value will be used.
  final pulumi.Input<int?>? maxConcurrentCdcTasks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeObjects':
          ?pulumi.Input.mapOptionalInputValue<MysqlRdbms, Map<String, dynamic>>(
            excludeObjects,
            (value) => value.toMap(),
          ),
      'includeObjects':
          ?pulumi.Input.mapOptionalInputValue<MysqlRdbms, Map<String, dynamic>>(
            includeObjects,
            (value) => value.toMap(),
          ),
      'maxConcurrentBackfillTasks': ?maxConcurrentBackfillTasks,
      'maxConcurrentCdcTasks': ?maxConcurrentCdcTasks,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludeObjects: pulumi.decodeOptionalObjectInput(
        map['excludeObjects'],
        MysqlRdbms.fromMap,
      ),
      includeObjects: pulumi.decodeOptionalObjectInput(
        map['includeObjects'],
        MysqlRdbms.fromMap,
      ),
      maxConcurrentBackfillTasks: pulumi.decodeOptionalInput(
        map['maxConcurrentBackfillTasks'],
        pulumi.decodeInt,
      ),
      maxConcurrentCdcTasks: pulumi.decodeOptionalInput(
        map['maxConcurrentCdcTasks'],
        pulumi.decodeInt,
      ),
    );
  }
}
