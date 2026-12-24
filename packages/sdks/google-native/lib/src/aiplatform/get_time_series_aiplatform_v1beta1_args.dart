// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_aiplatform_v1beta1_get_time_series_aiplatform_v1beta1_args_doc}
/// Arguments for getTimeSeries.
/// {@endtemplate}
/// {@macro pulumi_aiplatform_v1beta1_get_time_series_aiplatform_v1beta1_args_doc}
class const GetTimeSeriesAiplatformV1beta1Args({
  required final pulumi.Input<String> experimentId,
  required final pulumi.Input<String> location,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> runId,
  required final pulumi.Input<String> tensorboardId,
  required final pulumi.Input<String> timeSeriesId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'experimentId': experimentId,
      'location': location,
      'project': ?project,
      'runId': runId,
      'tensorboardId': tensorboardId,
      'timeSeriesId': timeSeriesId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      experimentId: pulumi.decodeInput(
        map['experimentId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      runId: pulumi.decodeInput(map['runId'], pulumi.decodeString),
      tensorboardId: pulumi.decodeInput(
        map['tensorboardId'],
        pulumi.decodeString,
      ),
      timeSeriesId: pulumi.decodeInput(
        map['timeSeriesId'],
        pulumi.decodeString,
      ),
    );
  }
}
