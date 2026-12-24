// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Target scaling by request utilization. Only applicable in the App Engine flexible environment.
class const RequestUtilizationAppengineV1beta({
  /// Target number of concurrent requests.
  final pulumi.Input<int?>? targetConcurrentRequests,

  /// Target requests per second.
  final pulumi.Input<int?>? targetRequestCountPerSecond,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'targetConcurrentRequests': ?targetConcurrentRequests,
      'targetRequestCountPerSecond': ?targetRequestCountPerSecond,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      targetConcurrentRequests: pulumi.decodeOptionalInput(
        map['targetConcurrentRequests'],
        pulumi.decodeInt,
      ),
      targetRequestCountPerSecond: pulumi.decodeOptionalInput(
        map['targetRequestCountPerSecond'],
        pulumi.decodeInt,
      ),
    );
  }
}
