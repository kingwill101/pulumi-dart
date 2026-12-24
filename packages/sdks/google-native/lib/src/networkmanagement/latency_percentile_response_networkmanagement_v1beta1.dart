// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Latency percentile rank and value.
class const LatencyPercentileResponseNetworkmanagementV1beta1({
  /// percent-th percentile of latency observed, in microseconds. Fraction of percent/100 of samples have latency lower or equal to the value of this field.
  required final pulumi.Input<String> latencyMicros,

  /// Percentage of samples this data point applies to.
  required final pulumi.Input<int> percent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'latencyMicros': latencyMicros,
      'percent': percent,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      latencyMicros: pulumi.decodeInput(
        map['latencyMicros'],
        pulumi.decodeString,
      ),
      percent: pulumi.decodeInput(map['percent'], pulumi.decodeInt),
    );
  }
}
