// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_adaptive_protection_config_auto_deploy_config.dart';
import 'security_policy_adaptive_protection_config_layer7_ddos_defense_config.dart';

/// Configuration options for Cloud Armor Adaptive Protection (CAAP).
class const SecurityPolicyAdaptiveProtectionConfig({
  final pulumi.Input<SecurityPolicyAdaptiveProtectionConfigAutoDeployConfig?>?
  autoDeployConfig,

  /// If set to true, enables Cloud Armor Machine Learning.
  final pulumi.Input<
    SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfig?
  >?
  layer7DdosDefenseConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDeployConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPolicyAdaptiveProtectionConfigAutoDeployConfig,
            Map<String, dynamic>
          >(autoDeployConfig, (value) => value.toMap()),
      'layer7DdosDefenseConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfig,
            Map<String, dynamic>
          >(layer7DdosDefenseConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoDeployConfig: pulumi.decodeOptionalObjectInput(
        map['autoDeployConfig'],
        SecurityPolicyAdaptiveProtectionConfigAutoDeployConfig.fromMap,
      ),
      layer7DdosDefenseConfig: pulumi.decodeOptionalObjectInput(
        map['layer7DdosDefenseConfig'],
        SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfig.fromMap,
      ),
    );
  }
}
