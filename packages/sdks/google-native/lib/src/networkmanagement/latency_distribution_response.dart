// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'latency_percentile_response.dart';

/// Describes measured latency distribution.
class const LatencyDistributionResponse({
  /// Representative latency percentiles.
  required final pulumi.Input<List<LatencyPercentileResponse>>
  latencyPercentiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'latencyPercentiles':
          pulumi.Input.mapInputValue<
            List<LatencyPercentileResponse>,
            List<Map<String, dynamic>>
          >(
            latencyPercentiles,
            (value) =>
                pulumi.Input.encodeList<
                  LatencyPercentileResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      latencyPercentiles: pulumi.decodeInput(
        map['latencyPercentiles'],
        (value) =>
            pulumi.decodeObjectList(value, LatencyPercentileResponse.fromMap),
      ),
    );
  }
}
