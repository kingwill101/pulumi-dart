// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains endpoint information specific to Ethereum nodes.
class const EthereumEndpointsResponse({
  /// The assigned URL for the node's Beacon API endpoint.
  required final pulumi.Input<String> beaconApiEndpoint,

  /// The assigned URL for the node's Beacon Prometheus metrics endpoint. See [Prometheus Metrics](https://lighthouse-book.sigmaprime.io/advanced_metrics.html) for more details.
  required final pulumi.Input<String> beaconPrometheusMetricsApiEndpoint,

  /// The assigned URL for the node's execution client's Prometheus metrics endpoint.
  required final pulumi.Input<String>
  executionClientPrometheusMetricsApiEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'beaconApiEndpoint': beaconApiEndpoint,
      'beaconPrometheusMetricsApiEndpoint': beaconPrometheusMetricsApiEndpoint,
      'executionClientPrometheusMetricsApiEndpoint':
          executionClientPrometheusMetricsApiEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      beaconApiEndpoint: pulumi.decodeInput(
        map['beaconApiEndpoint'],
        pulumi.decodeString,
      ),
      beaconPrometheusMetricsApiEndpoint: pulumi.decodeInput(
        map['beaconPrometheusMetricsApiEndpoint'],
        pulumi.decodeString,
      ),
      executionClientPrometheusMetricsApiEndpoint: pulumi.decodeInput(
        map['executionClientPrometheusMetricsApiEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
