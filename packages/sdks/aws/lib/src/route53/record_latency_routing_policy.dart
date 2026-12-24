// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RecordLatencyRoutingPolicy({
  /// An AWS region from which to measure latency. See http://docs.aws.amazon.com/Route53/latest/DeveloperGuide/routing-policy.html#routing-policy-latency
  required final pulumi.Input<String> region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'region': region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(region: pulumi.decodeInput(map['region'], pulumi.decodeString));
  }
}
