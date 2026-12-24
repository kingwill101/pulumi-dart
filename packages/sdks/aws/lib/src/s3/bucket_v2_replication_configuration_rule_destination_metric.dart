// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketV2ReplicationConfigurationRuleDestinationMetric({
  /// Threshold within which objects are to be replicated. The only valid value is `15`.
  final pulumi.Input<int?>? minutes,

  /// Status of replication metrics. Either `Enabled` or `Disabled`.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'minutes': ?minutes, 'status': ?status};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minutes: pulumi.decodeOptionalInput(map['minutes'], pulumi.decodeInt),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
