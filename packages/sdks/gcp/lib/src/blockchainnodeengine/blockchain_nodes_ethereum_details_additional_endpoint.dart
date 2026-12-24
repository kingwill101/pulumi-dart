// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BlockchainNodesEthereumDetailsAdditionalEndpoint({
  /// The assigned URL for the node's Beacon API endpoint.
  final pulumi.Input<String?>? beaconApiEndpoint,

  /// The assigned URL for the node's Beacon Prometheus metrics endpoint.
  final pulumi.Input<String?>? beaconPrometheusMetricsApiEndpoint,

  /// The assigned URL for the node's execution client's Prometheus metrics endpoint.
  final pulumi.Input<String?>? executionClientPrometheusMetricsApiEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'beaconApiEndpoint': ?beaconApiEndpoint,
      'beaconPrometheusMetricsApiEndpoint': ?beaconPrometheusMetricsApiEndpoint,
      'executionClientPrometheusMetricsApiEndpoint':
          ?executionClientPrometheusMetricsApiEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      beaconApiEndpoint: pulumi.decodeOptionalInput(
        map['beaconApiEndpoint'],
        pulumi.decodeString,
      ),
      beaconPrometheusMetricsApiEndpoint: pulumi.decodeOptionalInput(
        map['beaconPrometheusMetricsApiEndpoint'],
        pulumi.decodeString,
      ),
      executionClientPrometheusMetricsApiEndpoint: pulumi.decodeOptionalInput(
        map['executionClientPrometheusMetricsApiEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
