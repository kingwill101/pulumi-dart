// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Diagnostic Metrics properties
class MetricsResponse {
  /// The prometheus port to expose the metrics.
  final pulumi.Input<int?>? prometheusPort;

  /// Creates a new [MetricsResponse].
  /// [prometheusPort] The prometheus port to expose the metrics.
  new({pulumi.Input<int?>? prometheusPort})
    : prometheusPort = prometheusPort ?? pulumi.Input.fromValue(9600);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'prometheusPort': ?prometheusPort};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      prometheusPort: pulumi.decodeOptionalInput(
        map['prometheusPort'],
        pulumi.decodeInt,
      ),
    );
  }
}
