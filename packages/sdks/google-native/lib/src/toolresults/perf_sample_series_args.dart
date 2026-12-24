// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'basic_perf_sample_series.dart';

/// {@template pulumi_toolresults_v1beta3_perf_sample_series_args_doc}
/// The set of arguments for PerfSampleSeries.
/// {@endtemplate}
/// {@macro pulumi_toolresults_v1beta3_perf_sample_series_args_doc}
class const PerfSampleSeriesArgs({
  /// Basic series represented by a line chart
  final pulumi.Input<BasicPerfSampleSeries?>? basicPerfSampleSeries,
  required final pulumi.Input<String> executionId,
  required final pulumi.Input<String> historyId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> stepId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicPerfSampleSeries':
          ?pulumi.Input.mapOptionalInputValue<
            BasicPerfSampleSeries,
            Map<String, dynamic>
          >(basicPerfSampleSeries, (value) => value.toMap()),
      'executionId': executionId,
      'historyId': historyId,
      'project': ?project,
      'stepId': stepId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicPerfSampleSeries: pulumi.decodeOptionalObjectInput(
        map['basicPerfSampleSeries'],
        BasicPerfSampleSeries.fromMap,
      ),
      executionId: pulumi.decodeInput(map['executionId'], pulumi.decodeString),
      historyId: pulumi.decodeInput(map['historyId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      stepId: pulumi.decodeInput(map['stepId'], pulumi.decodeString),
    );
  }
}
