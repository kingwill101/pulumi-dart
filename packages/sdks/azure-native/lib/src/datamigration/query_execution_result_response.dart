// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'execution_statistics_response.dart';

/// Describes query analysis results for execution in source and target
class const QueryExecutionResultResponse({
  /// Query text retrieved from the source server
  final pulumi.Input<String?>? queryText,

  /// Query analysis result from the source
  final pulumi.Input<ExecutionStatisticsResponse?>? sourceResult,

  /// Total no. of statements in the batch
  final pulumi.Input<double?>? statementsInBatch,

  /// Query analysis result from the target
  final pulumi.Input<ExecutionStatisticsResponse?>? targetResult,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'queryText': ?queryText,
      'sourceResult':
          ?pulumi.Input.mapOptionalInputValue<
            ExecutionStatisticsResponse,
            Map<String, dynamic>
          >(sourceResult, (value) => value.toMap()),
      'statementsInBatch': ?statementsInBatch,
      'targetResult':
          ?pulumi.Input.mapOptionalInputValue<
            ExecutionStatisticsResponse,
            Map<String, dynamic>
          >(targetResult, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      queryText: pulumi.decodeOptionalInput(
        map['queryText'],
        pulumi.decodeString,
      ),
      sourceResult: pulumi.decodeOptionalObjectInput(
        map['sourceResult'],
        ExecutionStatisticsResponse.fromMap,
      ),
      statementsInBatch: pulumi.decodeOptionalInput(
        map['statementsInBatch'],
        pulumi.decodeNumber,
      ),
      targetResult: pulumi.decodeOptionalObjectInput(
        map['targetResult'],
        ExecutionStatisticsResponse.fromMap,
      ),
    );
  }
}
