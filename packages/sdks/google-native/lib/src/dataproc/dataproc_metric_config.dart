// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric.dart';

/// Dataproc metric config.
class const DataprocMetricConfig({
  /// Metrics sources to enable.
  required final pulumi.Input<List<Metric>> metrics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metrics':
          pulumi.Input.mapInputValue<List<Metric>, List<Map<String, dynamic>>>(
            metrics,
            (value) => pulumi.Input.encodeList<Metric, Map<String, dynamic>>(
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
        (value) => pulumi.decodeObjectList(value, Metric.fromMap),
      ),
    );
  }
}
