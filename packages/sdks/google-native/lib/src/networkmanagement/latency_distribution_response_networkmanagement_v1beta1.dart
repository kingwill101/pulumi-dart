// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'latency_percentile_response_networkmanagement_v1beta1.dart';

/// Describes measured latency distribution.
class const LatencyDistributionResponseNetworkmanagementV1beta1({
  /// Representative latency percentiles.
  required final pulumi.Input<
    List<LatencyPercentileResponseNetworkmanagementV1beta1>
  >
  latencyPercentiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'latencyPercentiles':
          pulumi.Input.mapInputValue<
            List<LatencyPercentileResponseNetworkmanagementV1beta1>,
            List<Map<String, dynamic>>
          >(
            latencyPercentiles,
            (value) =>
                pulumi.Input.encodeList<
                  LatencyPercentileResponseNetworkmanagementV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      latencyPercentiles: pulumi.decodeInput(
        map['latencyPercentiles'],
        (value) => pulumi.decodeObjectList(
          value,
          LatencyPercentileResponseNetworkmanagementV1beta1.fromMap,
        ),
      ),
    );
  }
}
