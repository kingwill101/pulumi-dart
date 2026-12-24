// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// WebhookThrottleConfig holds the configuration for throttling events
class const WebhookThrottleConfigPatch({
  /// ThrottleBurst is the maximum number of events sent at the same moment default 15 QPS
  final pulumi.Input<int?>? burst,

  /// ThrottleQPS maximum number of batches per second default 10 QPS
  final pulumi.Input<int?>? qps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'burst': ?burst, 'qps': ?qps};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      burst: pulumi.decodeOptionalInput(map['burst'], pulumi.decodeInt),
      qps: pulumi.decodeOptionalInput(map['qps'], pulumi.decodeInt),
    );
  }
}
