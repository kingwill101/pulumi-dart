// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegionSecurityPolicyRuleRateLimitOptionsRateLimitThreshold({
  /// Number of HTTP(S) requests for calculating the threshold.
  final pulumi.Input<int?>? count,

  /// Interval over which the threshold is computed.
  final pulumi.Input<int?>? intervalSec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': ?count, 'intervalSec': ?intervalSec};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
      intervalSec: pulumi.decodeOptionalInput(
        map['intervalSec'],
        pulumi.decodeInt,
      ),
    );
  }
}
