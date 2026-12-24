// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_adaptive_protection_config_auto_deploy_config_response_compute_beta.dart';
import 'security_policy_adaptive_protection_config_layer7_ddos_defense_config_response_compute_beta.dart';

/// Configuration options for Cloud Armor Adaptive Protection (CAAP).
class const SecurityPolicyAdaptiveProtectionConfigResponseComputeBeta({
  required final pulumi.Input<
    SecurityPolicyAdaptiveProtectionConfigAutoDeployConfigResponseComputeBeta
  >
  autoDeployConfig,

  /// If set to true, enables Cloud Armor Machine Learning.
  required final pulumi.Input<
    SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigResponseComputeBeta
  >
  layer7DdosDefenseConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDeployConfig':
          pulumi.Input.mapInputValue<
            SecurityPolicyAdaptiveProtectionConfigAutoDeployConfigResponseComputeBeta,
            Map<String, dynamic>
          >(autoDeployConfig, (value) => value.toMap()),
      'layer7DdosDefenseConfig':
          pulumi.Input.mapInputValue<
            SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigResponseComputeBeta,
            Map<String, dynamic>
          >(layer7DdosDefenseConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoDeployConfig: pulumi.decodeObjectInput(
        map['autoDeployConfig'],
        SecurityPolicyAdaptiveProtectionConfigAutoDeployConfigResponseComputeBeta
            .fromMap,
      ),
      layer7DdosDefenseConfig: pulumi.decodeObjectInput(
        map['layer7DdosDefenseConfig'],
        SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigResponseComputeBeta
            .fromMap,
      ),
    );
  }
}
