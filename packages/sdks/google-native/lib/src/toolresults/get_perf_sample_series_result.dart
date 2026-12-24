// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'basic_perf_sample_series_response.dart';

/// Result data returned by getPerfSampleSeries.
class const GetPerfSampleSeriesResult({
  /// Basic series represented by a line chart
  final BasicPerfSampleSeriesResponse? basicPerfSampleSeries,

  /// A tool results execution ID.
  final String? executionId,

  /// A tool results history ID.
  final String? historyId,

  /// The cloud project
  final String? project,

  /// A sample series id
  final String? sampleSeriesId,

  /// A tool results step ID.
  final String? stepId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicPerfSampleSeries': ?basicPerfSampleSeries?.toMap(),
      'executionId': ?executionId,
      'historyId': ?historyId,
      'project': ?project,
      'sampleSeriesId': ?sampleSeriesId,
      'stepId': ?stepId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicPerfSampleSeries: pulumi.decodeNullableObject(
        map['basicPerfSampleSeries'],
        BasicPerfSampleSeriesResponse.fromMap,
      ),
      executionId: pulumi.decodeOptional(
        map['executionId'],
        pulumi.decodeString,
      ),
      historyId: pulumi.decodeOptional(map['historyId'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      sampleSeriesId: pulumi.decodeOptional(
        map['sampleSeriesId'],
        pulumi.decodeString,
      ),
      stepId: pulumi.decodeOptional(map['stepId'], pulumi.decodeString),
    );
  }
}
