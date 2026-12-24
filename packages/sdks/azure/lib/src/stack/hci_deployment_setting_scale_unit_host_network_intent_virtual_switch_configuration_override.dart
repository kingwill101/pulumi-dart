// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HciDeploymentSettingScaleUnitHostNetworkIntentVirtualSwitchConfigurationOverride({
  /// Specifies the IoV enable status for Virtual Switch. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<String?>? enableIov,

  /// Specifies the load balancing algorithm for Virtual Switch. Changing this forces a new Stack HCI Deployment Setting to be created.
  final pulumi.Input<String?>? loadBalancingAlgorithm,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableIov': ?enableIov,
      'loadBalancingAlgorithm': ?loadBalancingAlgorithm,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableIov: pulumi.decodeOptionalInput(
        map['enableIov'],
        pulumi.decodeString,
      ),
      loadBalancingAlgorithm: pulumi.decodeOptionalInput(
        map['loadBalancingAlgorithm'],
        pulumi.decodeString,
      ),
    );
  }
}
