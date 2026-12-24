// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_security_policy_adaptive_protection_config_layer7_ddos_defense_config_threshold_config.dart';

class const GetSecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfig({
  /// If set to true, enables CAAP for L7 DDoS detection.
  required final pulumi.Input<bool> enable,

  /// Rule visibility. Supported values include: "STANDARD", "PREMIUM".
  required final pulumi.Input<String> ruleVisibility,

  /// Configuration options for layer7 adaptive protection for various customizable thresholds.
  required final pulumi.Input<
    List<
      GetSecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigThresholdConfig
    >
  >
  thresholdConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enable': enable,
      'ruleVisibility': ruleVisibility,
      'thresholdConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetSecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigThresholdConfig
            >,
            List<Map<String, dynamic>>
          >(
            thresholdConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigThresholdConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enable: pulumi.decodeInput(map['enable'], pulumi.decodeBool),
      ruleVisibility: pulumi.decodeInput(
        map['ruleVisibility'],
        pulumi.decodeString,
      ),
      thresholdConfigs: pulumi.decodeInput(
        map['thresholdConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigThresholdConfig
              .fromMap,
        ),
      ),
    );
  }
}
