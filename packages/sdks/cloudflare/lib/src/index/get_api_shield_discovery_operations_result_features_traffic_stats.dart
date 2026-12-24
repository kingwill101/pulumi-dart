// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApiShieldDiscoveryOperationsResultFeaturesTrafficStats({
  required final pulumi.Input<String> lastUpdated,

  /// The period in seconds these statistics were computed over
  required final pulumi.Input<int> periodSeconds,

  /// The average number of requests seen during this period
  required final pulumi.Input<double> requests,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastUpdated': lastUpdated,
      'periodSeconds': periodSeconds,
      'requests': requests,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastUpdated: pulumi.decodeInput(map['lastUpdated'], pulumi.decodeString),
      periodSeconds: pulumi.decodeInput(map['periodSeconds'], pulumi.decodeInt),
      requests: pulumi.decodeInput(map['requests'], pulumi.decodeNumber),
    );
  }
}
