// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecurityPolicyRuleRateLimitOptionsThresholdResponseComputeBeta({
  /// Number of HTTP(S) requests for calculating the threshold.
  required final pulumi.Input<int> count,

  /// Interval over which the threshold is computed.
  required final pulumi.Input<int> intervalSec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': count, 'intervalSec': intervalSec};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      intervalSec: pulumi.decodeInput(map['intervalSec'], pulumi.decodeInt),
    );
  }
}
