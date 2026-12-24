// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterClusterConfigDataprocMetricConfigMetric({
  /// One or more [available OSS metrics] (https://cloud.google.com/dataproc/docs/guides/monitoring#available_oss_metrics) to collect for the metric course.
  ///
  /// - - -
  final pulumi.Input<List<String>?>? metricOverrides,

  /// A source for the collection of Dataproc OSS metrics (see [available OSS metrics](https://cloud.google.com//dataproc/docs/guides/monitoring#available_oss_metrics)).
  required final pulumi.Input<String> metricSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricOverrides': ?metricOverrides,
      'metricSource': metricSource,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricOverrides: pulumi.decodeOptionalInput(
        map['metricOverrides'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      metricSource: pulumi.decodeInput(
        map['metricSource'],
        pulumi.decodeString,
      ),
    );
  }
}
