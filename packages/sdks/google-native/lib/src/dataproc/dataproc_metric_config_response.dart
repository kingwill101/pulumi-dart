// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_response.dart';

/// Dataproc metric config.
class const DataprocMetricConfigResponse({
  /// Metrics sources to enable.
  required final pulumi.Input<List<MetricResponse>> metrics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metrics':
          pulumi.Input.mapInputValue<
            List<MetricResponse>,
            List<Map<String, dynamic>>
          >(
            metrics,
            (value) =>
                pulumi.Input.encodeList<MetricResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metrics: pulumi.decodeInput(
        map['metrics'],
        (value) => pulumi.decodeObjectList(value, MetricResponse.fromMap),
      ),
    );
  }
}
