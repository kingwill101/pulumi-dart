// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration parameters of autoscaling based on load balancing.
class const AutoscalingPolicyLoadBalancingUtilizationResponseComputeBeta({
  /// Fraction of backend capacity utilization (set in HTTP(S) load balancing configuration) that the autoscaler maintains. Must be a positive float value. If not defined, the default is 0.8.
  required final pulumi.Input<double> utilizationTarget,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'utilizationTarget': utilizationTarget};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      utilizationTarget: pulumi.decodeInput(
        map['utilizationTarget'],
        pulumi.decodeNumber,
      ),
    );
  }
}
