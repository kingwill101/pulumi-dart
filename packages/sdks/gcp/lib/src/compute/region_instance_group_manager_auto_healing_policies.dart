// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegionInstanceGroupManagerAutoHealingPolicies({
  /// The health check resource that signals autohealing.
  required final pulumi.Input<String> healthCheck,

  /// The number of seconds that the managed instance group waits before
  /// it applies autohealing policies to new instances or recently recreated instances. Between 0 and 3600.
  required final pulumi.Input<int> initialDelaySec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'healthCheck': healthCheck,
      'initialDelaySec': initialDelaySec,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      healthCheck: pulumi.decodeInput(map['healthCheck'], pulumi.decodeString),
      initialDelaySec: pulumi.decodeInput(
        map['initialDelaySec'],
        pulumi.decodeInt,
      ),
    );
  }
}
