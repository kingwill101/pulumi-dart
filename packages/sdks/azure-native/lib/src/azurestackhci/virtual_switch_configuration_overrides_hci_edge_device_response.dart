// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The VirtualSwitchConfigurationOverrides of a cluster.
class const VirtualSwitchConfigurationOverridesHciEdgeDeviceResponse({
  /// Enable IoV for Virtual Switch
  required final pulumi.Input<String> enableIov,

  /// Load Balancing Algorithm for Virtual Switch
  required final pulumi.Input<String> loadBalancingAlgorithm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableIov': enableIov,
      'loadBalancingAlgorithm': loadBalancingAlgorithm,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableIov: pulumi.decodeInput(map['enableIov'], pulumi.decodeString),
      loadBalancingAlgorithm: pulumi.decodeInput(
        map['loadBalancingAlgorithm'],
        pulumi.decodeString,
      ),
    );
  }
}
