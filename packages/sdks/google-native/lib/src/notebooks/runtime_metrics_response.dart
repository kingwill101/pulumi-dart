// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Contains runtime daemon metrics, such as OS and kernels and sessions stats.
class const RuntimeMetricsResponse({
  /// The system metrics.
  required final pulumi.Input<Map<String, String>> systemMetrics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'systemMetrics': systemMetrics};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      systemMetrics: pulumi.decodeInput(
        map['systemMetrics'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
