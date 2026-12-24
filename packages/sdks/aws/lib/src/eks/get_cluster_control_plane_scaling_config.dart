// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterControlPlaneScalingConfig({
  /// The control plane scaling tier. Valid values are `standard`, `tier-xl`, `tier-2xl`, `tier-4xl`, or `tier-8xl`.
  required final pulumi.Input<String> tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tier': tier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(tier: pulumi.decodeInput(map['tier'], pulumi.decodeString));
  }
}
