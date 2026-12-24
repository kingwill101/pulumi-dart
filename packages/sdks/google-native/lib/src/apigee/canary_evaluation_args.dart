// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_apigee_v1_canary_evaluation_metric_labels.dart';

/// {@template pulumi_apigee_v1_canary_evaluation_args_doc}
/// The set of arguments for CanaryEvaluation.
/// {@endtemplate}
/// {@macro pulumi_apigee_v1_canary_evaluation_args_doc}
class const CanaryEvaluationArgs({
  /// The stable version that is serving requests.
  required final pulumi.Input<String> control,

  /// End time for the evaluation's analysis.
  required final pulumi.Input<String> endTime,
  required final pulumi.Input<String> instanceId,

  /// Labels used to filter the metrics used for a canary evaluation.
  required final pulumi.Input<GoogleCloudApigeeV1CanaryEvaluationMetricLabels>
  metricLabels,
  required final pulumi.Input<String> organizationId,

  /// Start time for the canary evaluation's analysis.
  required final pulumi.Input<String> startTime,

  /// The newer version that is serving requests.
  required final pulumi.Input<String> treatment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'control': control,
      'endTime': endTime,
      'instanceId': instanceId,
      'metricLabels':
          pulumi.Input.mapInputValue<
            GoogleCloudApigeeV1CanaryEvaluationMetricLabels,
            Map<String, dynamic>
          >(metricLabels, (value) => value.toMap()),
      'organizationId': organizationId,
      'startTime': startTime,
      'treatment': treatment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      control: pulumi.decodeInput(map['control'], pulumi.decodeString),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      metricLabels: pulumi.decodeObjectInput(
        map['metricLabels'],
        GoogleCloudApigeeV1CanaryEvaluationMetricLabels.fromMap,
      ),
      organizationId: pulumi.decodeInput(
        map['organizationId'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      treatment: pulumi.decodeInput(map['treatment'], pulumi.decodeString),
    );
  }
}
