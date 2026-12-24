// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_parallel_upgrade_config_response.dart';

/// BareMetalNodePoolUpgradePolicy defines the node pool upgrade policy.
class const BareMetalNodePoolUpgradePolicyResponse({
  /// The parallel upgrade settings for worker node pools.
  required final pulumi.Input<BareMetalParallelUpgradeConfigResponse>
  parallelUpgradeConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parallelUpgradeConfig':
          pulumi.Input.mapInputValue<
            BareMetalParallelUpgradeConfigResponse,
            Map<String, dynamic>
          >(parallelUpgradeConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parallelUpgradeConfig: pulumi.decodeObjectInput(
        map['parallelUpgradeConfig'],
        BareMetalParallelUpgradeConfigResponse.fromMap,
      ),
    );
  }
}
