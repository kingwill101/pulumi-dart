// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_adaptive_protection_config_layer7_ddos_defense_config_response_compute_v1.dart';

/// Configuration options for Cloud Armor Adaptive Protection (CAAP).
class const SecurityPolicyAdaptiveProtectionConfigResponseComputeV1({
  /// If set to true, enables Cloud Armor Machine Learning.
  required final pulumi.Input<
    SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigResponseComputeV1
  >
  layer7DdosDefenseConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'layer7DdosDefenseConfig':
          pulumi.Input.mapInputValue<
            SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigResponseComputeV1,
            Map<String, dynamic>
          >(layer7DdosDefenseConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      layer7DdosDefenseConfig: pulumi.decodeObjectInput(
        map['layer7DdosDefenseConfig'],
        SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigResponseComputeV1
            .fromMap,
      ),
    );
  }
}
