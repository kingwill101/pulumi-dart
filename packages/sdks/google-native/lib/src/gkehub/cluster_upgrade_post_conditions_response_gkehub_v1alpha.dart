// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Post conditional checks after an upgrade has been applied on all eligible clusters.
class const ClusterUpgradePostConditionsResponseGkehubV1alpha({
  /// Amount of time to "soak" after a rollout has been finished before marking it COMPLETE. Cannot exceed 30 days. Required.
  required final pulumi.Input<String> soaking,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'soaking': soaking};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      soaking: pulumi.decodeInput(map['soaking'], pulumi.decodeString),
    );
  }
}
