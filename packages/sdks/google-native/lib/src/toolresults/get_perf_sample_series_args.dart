// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_toolresults_v1beta3_get_perf_sample_series_args_doc}
/// Arguments for getPerfSampleSeries.
/// {@endtemplate}
/// {@macro pulumi_toolresults_v1beta3_get_perf_sample_series_args_doc}
class const GetPerfSampleSeriesArgs({
  required final pulumi.Input<String> executionId,
  required final pulumi.Input<String> historyId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> sampleSeriesId,
  required final pulumi.Input<String> stepId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'executionId': executionId,
      'historyId': historyId,
      'project': ?project,
      'sampleSeriesId': sampleSeriesId,
      'stepId': stepId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      executionId: pulumi.decodeInput(map['executionId'], pulumi.decodeString),
      historyId: pulumi.decodeInput(map['historyId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      sampleSeriesId: pulumi.decodeInput(
        map['sampleSeriesId'],
        pulumi.decodeString,
      ),
      stepId: pulumi.decodeInput(map['stepId'], pulumi.decodeString),
    );
  }
}
