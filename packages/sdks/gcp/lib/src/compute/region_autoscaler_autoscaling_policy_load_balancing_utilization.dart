// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegionAutoscalerAutoscalingPolicyLoadBalancingUtilization({
  /// Fraction of backend capacity utilization (set in HTTP(s) load
  /// balancing configuration) that autoscaler should maintain. Must
  /// be a positive float value. If not defined, the default is 0.8.
  required final pulumi.Input<double> target,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'target': target};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(target: pulumi.decodeInput(map['target'], pulumi.decodeNumber));
  }
}
