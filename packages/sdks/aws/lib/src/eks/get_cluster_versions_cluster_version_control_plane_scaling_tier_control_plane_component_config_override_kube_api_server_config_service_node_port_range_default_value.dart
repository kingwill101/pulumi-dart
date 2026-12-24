// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterVersionsClusterVersionControlPlaneScalingTierControlPlaneComponentConfigOverrideKubeApiServerConfigServiceNodePortRangeDefaultValue({
  /// The allowed range for the maximum port (`min`, `max`).
  required final pulumi.Input<int> maxPort,

  /// The allowed range for the minimum port (`min`, `max`).
  required final pulumi.Input<int> minPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'maxPort': maxPort, 'minPort': minPort};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxPort: pulumi.decodeInput(map['maxPort'], pulumi.decodeInt),
      minPort: pulumi.decodeInput(map['minPort'], pulumi.decodeInt),
    );
  }
}
