// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_parallel_upgrade_config.dart';

/// BareMetalNodePoolUpgradePolicy defines the node pool upgrade policy.
class const BareMetalNodePoolUpgradePolicy({
  /// The parallel upgrade settings for worker node pools.
  final pulumi.Input<BareMetalParallelUpgradeConfig?>? parallelUpgradeConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parallelUpgradeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalParallelUpgradeConfig,
            Map<String, dynamic>
          >(parallelUpgradeConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parallelUpgradeConfig: pulumi.decodeOptionalObjectInput(
        map['parallelUpgradeConfig'],
        BareMetalParallelUpgradeConfig.fromMap,
      ),
    );
  }
}
