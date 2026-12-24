// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains cluster daemon metrics, such as HDFS and YARN stats.Beta Feature: This report is available for testing purposes only. It may be changed before final release.
class const ClusterMetricsResponseDataprocV1beta2({
  /// The HDFS metrics.
  required final pulumi.Input<Map<String, String>> hdfsMetrics,

  /// The YARN metrics.
  required final pulumi.Input<Map<String, String>> yarnMetrics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'hdfsMetrics': hdfsMetrics,
      'yarnMetrics': yarnMetrics,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      hdfsMetrics: pulumi.decodeInput(
        map['hdfsMetrics'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      yarnMetrics: pulumi.decodeInput(
        map['yarnMetrics'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
