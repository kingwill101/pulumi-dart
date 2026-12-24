// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'throttling_metric_response.dart';

class const ThrottlingRuleResponse({
  /// The action.
  required final pulumi.Input<String> action,

  /// The application id.
  final pulumi.Input<List<String>?>? applicationId,

  /// The metrics.
  required final pulumi.Input<List<ThrottlingMetricResponse>> metrics,

  /// The required features.
  final pulumi.Input<List<String>?>? requiredFeatures,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'applicationId': ?applicationId,
      'metrics':
          pulumi.Input.mapInputValue<
            List<ThrottlingMetricResponse>,
            List<Map<String, dynamic>>
          >(
            metrics,
            (value) =>
                pulumi.Input.encodeList<
                  ThrottlingMetricResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requiredFeatures': ?requiredFeatures,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      metrics: pulumi.decodeInput(
        map['metrics'],
        (value) =>
            pulumi.decodeObjectList(value, ThrottlingMetricResponse.fromMap),
      ),
      requiredFeatures: pulumi.decodeOptionalInput(
        map['requiredFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
