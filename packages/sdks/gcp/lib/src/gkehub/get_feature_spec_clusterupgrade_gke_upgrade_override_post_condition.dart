// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFeatureSpecClusterupgradeGkeUpgradeOverridePostCondition({
  /// Amount of time to "soak" after a rollout has been finished before marking it COMPLETE. Cannot exceed 30 days.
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
