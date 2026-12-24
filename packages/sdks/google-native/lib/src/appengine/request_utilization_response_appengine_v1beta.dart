// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Target scaling by request utilization. Only applicable in the App Engine flexible environment.
class const RequestUtilizationResponseAppengineV1beta({
  /// Target number of concurrent requests.
  required final pulumi.Input<int> targetConcurrentRequests,

  /// Target requests per second.
  required final pulumi.Input<int> targetRequestCountPerSecond,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetConcurrentRequests': targetConcurrentRequests,
      'targetRequestCountPerSecond': targetRequestCountPerSecond,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetConcurrentRequests: pulumi.decodeInput(
        map['targetConcurrentRequests'],
        pulumi.decodeInt,
      ),
      targetRequestCountPerSecond: pulumi.decodeInput(
        map['targetRequestCountPerSecond'],
        pulumi.decodeInt,
      ),
    );
  }
}
