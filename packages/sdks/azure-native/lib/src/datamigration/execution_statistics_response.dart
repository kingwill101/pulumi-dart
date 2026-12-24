// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'wait_statistics_response.dart';

/// Description about the errors happen while performing migration validation
class const ExecutionStatisticsResponse({
  /// CPU Time in millisecond(s) for the query execution
  final pulumi.Input<double?>? cpuTimeMs,

  /// Time taken in millisecond(s) for executing the query
  final pulumi.Input<double?>? elapsedTimeMs,

  /// No. of query executions
  final pulumi.Input<double?>? executionCount,

  /// Indicates whether the query resulted in an error
  final pulumi.Input<bool?>? hasErrors,

  /// List of sql Errors
  final pulumi.Input<List<String>?>? sqlErrors,

  /// Dictionary of sql query execution wait types and the respective statistics
  final pulumi.Input<Map<String, WaitStatisticsResponse>?>? waitStats,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpuTimeMs': ?cpuTimeMs,
      'elapsedTimeMs': ?elapsedTimeMs,
      'executionCount': ?executionCount,
      'hasErrors': ?hasErrors,
      'sqlErrors': ?sqlErrors,
      'waitStats':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, WaitStatisticsResponse>,
            Map<String, Map<String, dynamic>>
          >(
            waitStats,
            (value) =>
                pulumi.Input.encodeMapValues<
                  WaitStatisticsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuTimeMs: pulumi.decodeOptionalInput(
        map['cpuTimeMs'],
        pulumi.decodeNumber,
      ),
      elapsedTimeMs: pulumi.decodeOptionalInput(
        map['elapsedTimeMs'],
        pulumi.decodeNumber,
      ),
      executionCount: pulumi.decodeOptionalInput(
        map['executionCount'],
        pulumi.decodeNumber,
      ),
      hasErrors: pulumi.decodeOptionalInput(
        map['hasErrors'],
        pulumi.decodeBool,
      ),
      sqlErrors: pulumi.decodeOptionalInput(
        map['sqlErrors'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      waitStats: pulumi.decodeOptionalInput(
        map['waitStats'],
        (value) =>
            pulumi.decodeObjectMap(value, WaitStatisticsResponse.fromMap),
      ),
    );
  }
}
