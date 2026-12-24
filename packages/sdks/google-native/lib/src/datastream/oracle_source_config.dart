// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'oracle_rdbms.dart';

/// Oracle data source configuration
class const OracleSourceConfig({
  /// Drop large object values.
  final pulumi.Input<Map<String, dynamic>?>? dropLargeObjects,

  /// Oracle objects to exclude from the stream.
  final pulumi.Input<OracleRdbms?>? excludeObjects,

  /// Oracle objects to include in the stream.
  final pulumi.Input<OracleRdbms?>? includeObjects,

  /// Maximum number of concurrent backfill tasks. The number should be non-negative. If not set (or set to 0), the system's default value is used.
  final pulumi.Input<int?>? maxConcurrentBackfillTasks,

  /// Maximum number of concurrent CDC tasks. The number should be non-negative. If not set (or set to 0), the system's default value is used.
  final pulumi.Input<int?>? maxConcurrentCdcTasks,

  /// Stream large object values. NOTE: This feature is currently experimental.
  final pulumi.Input<Map<String, dynamic>?>? streamLargeObjects,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dropLargeObjects': ?dropLargeObjects,
      'excludeObjects':
          ?pulumi.Input.mapOptionalInputValue<
            OracleRdbms,
            Map<String, dynamic>
          >(excludeObjects, (value) => value.toMap()),
      'includeObjects':
          ?pulumi.Input.mapOptionalInputValue<
            OracleRdbms,
            Map<String, dynamic>
          >(includeObjects, (value) => value.toMap()),
      'maxConcurrentBackfillTasks': ?maxConcurrentBackfillTasks,
      'maxConcurrentCdcTasks': ?maxConcurrentCdcTasks,
      'streamLargeObjects': ?streamLargeObjects,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dropLargeObjects: pulumi.decodeOptionalInput(
        map['dropLargeObjects'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      excludeObjects: pulumi.decodeOptionalObjectInput(
        map['excludeObjects'],
        OracleRdbms.fromMap,
      ),
      includeObjects: pulumi.decodeOptionalObjectInput(
        map['includeObjects'],
        OracleRdbms.fromMap,
      ),
      maxConcurrentBackfillTasks: pulumi.decodeOptionalInput(
        map['maxConcurrentBackfillTasks'],
        pulumi.decodeInt,
      ),
      maxConcurrentCdcTasks: pulumi.decodeOptionalInput(
        map['maxConcurrentCdcTasks'],
        pulumi.decodeInt,
      ),
      streamLargeObjects: pulumi.decodeOptionalInput(
        map['streamLargeObjects'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
