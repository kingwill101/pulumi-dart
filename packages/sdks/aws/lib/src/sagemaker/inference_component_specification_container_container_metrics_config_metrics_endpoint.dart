// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InferenceComponentSpecificationContainerContainerMetricsConfigMetricsEndpoint({
  /// Interval in seconds at which metrics are published. Valid values: `10`, `30`, `60`, `120`, `180`, `240`, `300`. Defaults to `60`.
  final pulumi.Input<int?>? metricPublishFrequencyInSeconds,

  /// Path to the metrics endpoint. Must start with `/`. Maximum 256 characters.
  required final pulumi.Input<String> metricsEndpointPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricPublishFrequencyInSeconds': ?metricPublishFrequencyInSeconds,
      'metricsEndpointPath': metricsEndpointPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricPublishFrequencyInSeconds: pulumi.decodeOptionalInput(
        map['metricPublishFrequencyInSeconds'],
        pulumi.decodeInt,
      ),
      metricsEndpointPath: pulumi.decodeInput(
        map['metricsEndpointPath'],
        pulumi.decodeString,
      ),
    );
  }
}
