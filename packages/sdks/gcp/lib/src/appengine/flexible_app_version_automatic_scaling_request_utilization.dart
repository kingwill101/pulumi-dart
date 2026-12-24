// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlexibleAppVersionAutomaticScalingRequestUtilization({
  /// Target number of concurrent requests.
  final pulumi.Input<double?>? targetConcurrentRequests,

  /// Target requests per second.
  final pulumi.Input<String?>? targetRequestCountPerSecond,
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
        pulumi.decodeNumber,
      ),
      targetRequestCountPerSecond: pulumi.decodeOptionalInput(
        map['targetRequestCountPerSecond'],
        pulumi.decodeString,
      ),
    );
  }
}
