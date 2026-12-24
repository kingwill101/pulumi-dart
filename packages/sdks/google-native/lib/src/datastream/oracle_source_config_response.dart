// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'oracle_rdbms_response.dart';

/// Oracle data source configuration
class const OracleSourceConfigResponse({
  /// Drop large object values.
  required final pulumi.Input<Map<String, dynamic>> dropLargeObjects,

  /// Oracle objects to exclude from the stream.
  required final pulumi.Input<OracleRdbmsResponse> excludeObjects,

  /// Oracle objects to include in the stream.
  required final pulumi.Input<OracleRdbmsResponse> includeObjects,

  /// Maximum number of concurrent backfill tasks. The number should be non-negative. If not set (or set to 0), the system's default value is used.
  required final pulumi.Input<int> maxConcurrentBackfillTasks,

  /// Maximum number of concurrent CDC tasks. The number should be non-negative. If not set (or set to 0), the system's default value is used.
  required final pulumi.Input<int> maxConcurrentCdcTasks,

  /// Stream large object values. NOTE: This feature is currently experimental.
  required final pulumi.Input<Map<String, dynamic>> streamLargeObjects,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dropLargeObjects': dropLargeObjects,
      'excludeObjects':
          pulumi.Input.mapInputValue<OracleRdbmsResponse, Map<String, dynamic>>(
            excludeObjects,
            (value) => value.toMap(),
          ),
      'includeObjects':
          pulumi.Input.mapInputValue<OracleRdbmsResponse, Map<String, dynamic>>(
            includeObjects,
            (value) => value.toMap(),
          ),
      'maxConcurrentBackfillTasks': maxConcurrentBackfillTasks,
      'maxConcurrentCdcTasks': maxConcurrentCdcTasks,
      'streamLargeObjects': streamLargeObjects,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dropLargeObjects: pulumi.decodeInput(
        map['dropLargeObjects'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      excludeObjects: pulumi.decodeObjectInput(
        map['excludeObjects'],
        OracleRdbmsResponse.fromMap,
      ),
      includeObjects: pulumi.decodeObjectInput(
        map['includeObjects'],
        OracleRdbmsResponse.fromMap,
      ),
      maxConcurrentBackfillTasks: pulumi.decodeInput(
        map['maxConcurrentBackfillTasks'],
        pulumi.decodeInt,
      ),
      maxConcurrentCdcTasks: pulumi.decodeInput(
        map['maxConcurrentCdcTasks'],
        pulumi.decodeInt,
      ),
      streamLargeObjects: pulumi.decodeInput(
        map['streamLargeObjects'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
