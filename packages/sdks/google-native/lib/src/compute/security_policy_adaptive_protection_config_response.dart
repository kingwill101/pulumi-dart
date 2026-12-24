// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_adaptive_protection_config_auto_deploy_config_response.dart';
import 'security_policy_adaptive_protection_config_layer7_ddos_defense_config_response.dart';

/// Configuration options for Cloud Armor Adaptive Protection (CAAP).
class const SecurityPolicyAdaptiveProtectionConfigResponse({
  required final pulumi.Input<
    SecurityPolicyAdaptiveProtectionConfigAutoDeployConfigResponse
  >
  autoDeployConfig,

  /// If set to true, enables Cloud Armor Machine Learning.
  required final pulumi.Input<
    SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigResponse
  >
  layer7DdosDefenseConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDeployConfig':
          pulumi.Input.mapInputValue<
            SecurityPolicyAdaptiveProtectionConfigAutoDeployConfigResponse,
            Map<String, dynamic>
          >(autoDeployConfig, (value) => value.toMap()),
      'layer7DdosDefenseConfig':
          pulumi.Input.mapInputValue<
            SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigResponse,
            Map<String, dynamic>
          >(layer7DdosDefenseConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoDeployConfig: pulumi.decodeObjectInput(
        map['autoDeployConfig'],
        SecurityPolicyAdaptiveProtectionConfigAutoDeployConfigResponse.fromMap,
      ),
      layer7DdosDefenseConfig: pulumi.decodeObjectInput(
        map['layer7DdosDefenseConfig'],
        SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigResponse
            .fromMap,
      ),
    );
  }
}
