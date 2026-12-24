// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'mysql_rdbms_response.dart';

/// MySQL source configuration
class const MysqlSourceConfigResponse({
  /// MySQL objects to exclude from the stream.
  required final pulumi.Input<MysqlRdbmsResponse> excludeObjects,

  /// MySQL objects to retrieve from the source.
  required final pulumi.Input<MysqlRdbmsResponse> includeObjects,

  /// Maximum number of concurrent backfill tasks. The number should be non negative. If not set (or set to 0), the system's default value will be used.
  required final pulumi.Input<int> maxConcurrentBackfillTasks,

  /// Maximum number of concurrent CDC tasks. The number should be non negative. If not set (or set to 0), the system's default value will be used.
  required final pulumi.Input<int> maxConcurrentCdcTasks,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'excludeObjects':
          pulumi.Input.mapInputValue<MysqlRdbmsResponse, Map<String, dynamic>>(
            excludeObjects,
            (value) => value.toMap(),
          ),
      'includeObjects':
          pulumi.Input.mapInputValue<MysqlRdbmsResponse, Map<String, dynamic>>(
            includeObjects,
            (value) => value.toMap(),
          ),
      'maxConcurrentBackfillTasks': maxConcurrentBackfillTasks,
      'maxConcurrentCdcTasks': maxConcurrentCdcTasks,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      excludeObjects: pulumi.decodeObjectInput(
        map['excludeObjects'],
        MysqlRdbmsResponse.fromMap,
      ),
      includeObjects: pulumi.decodeObjectInput(
        map['includeObjects'],
        MysqlRdbmsResponse.fromMap,
      ),
      maxConcurrentBackfillTasks: pulumi.decodeInput(
        map['maxConcurrentBackfillTasks'],
        pulumi.decodeInt,
      ),
      maxConcurrentCdcTasks: pulumi.decodeInput(
        map['maxConcurrentCdcTasks'],
        pulumi.decodeInt,
      ),
    );
  }
}
