// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_canary_evaluation_metric_labels_response.dart';

/// Result data returned by getCanaryEvaluation.
class const GetCanaryEvaluationResult({
  /// The stable version that is serving requests.
  final String? control,

  /// Create time of the canary evaluation.
  final String? createTime,

  /// End time for the evaluation's analysis.
  final String? endTime,

  /// Labels used to filter the metrics used for a canary evaluation.
  final GoogleCloudApigeeV1CanaryEvaluationMetricLabelsResponse? metricLabels,

  /// Name of the canary evalution.
  final String? name,

  /// Start time for the canary evaluation's analysis.
  final String? startTime,

  /// The current state of the canary evaluation.
  final String? state,

  /// The newer version that is serving requests.
  final String? treatment,

  /// The resulting verdict of the canary evaluations: NONE, PASS, or FAIL.
  final String? verdict,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'control': ?control,
      'createTime': ?createTime,
      'endTime': ?endTime,
      'metricLabels': ?metricLabels?.toMap(),
      'name': ?name,
      'startTime': ?startTime,
      'state': ?state,
      'treatment': ?treatment,
      'verdict': ?verdict,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      control: pulumi.decodeOptional(map['control'], pulumi.decodeString),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      endTime: pulumi.decodeOptional(map['endTime'], pulumi.decodeString),
      metricLabels: pulumi.decodeNullableObject(
        map['metricLabels'],
        GoogleCloudApigeeV1CanaryEvaluationMetricLabelsResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      startTime: pulumi.decodeOptional(map['startTime'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      treatment: pulumi.decodeOptional(map['treatment'], pulumi.decodeString),
      verdict: pulumi.decodeOptional(map['verdict'], pulumi.decodeString),
    );
  }
}
