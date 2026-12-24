// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBucketReplicationConfigurationRuleDestinationMetricEventThreshold({
  /// Time in minutes.
  required final pulumi.Input<int> minutes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'minutes': minutes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(minutes: pulumi.decodeInput(map['minutes'], pulumi.decodeInt));
  }
}
