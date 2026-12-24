// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies a bandwidth limit for an agent pool.
class const BandwidthLimit({
  /// Bandwidth rate in megabytes per second, distributed across all the agents in the pool.
  final pulumi.Input<String?>? limitMbps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'limitMbps': ?limitMbps};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      limitMbps: pulumi.decodeOptionalInput(
        map['limitMbps'],
        pulumi.decodeString,
      ),
    );
  }
}
