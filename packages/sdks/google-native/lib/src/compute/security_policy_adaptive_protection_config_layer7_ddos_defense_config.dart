// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_adaptive_protection_config_layer7_ddos_defense_config_rule_visibility.dart';
import 'security_policy_adaptive_protection_config_layer7_ddos_defense_config_threshold_config.dart';

/// Configuration options for L7 DDoS detection. This field is only supported in Global Security Policies of type CLOUD_ARMOR.
class const SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfig({
  /// If set to true, enables CAAP for L7 DDoS detection. This field is only supported in Global Security Policies of type CLOUD_ARMOR.
  final pulumi.Input<bool?>? enable,

  /// Rule visibility can be one of the following: STANDARD - opaque rules. (default) PREMIUM - transparent rules. This field is only supported in Global Security Policies of type CLOUD_ARMOR.
  final pulumi.Input<
    SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigRuleVisibility?
  >?
  ruleVisibility,

  /// Configuration options for layer7 adaptive protection for various customizable thresholds.
  final pulumi.Input<
    List<
      SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigThresholdConfig
    >?
  >?
  thresholdConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enable': ?enable,
      'ruleVisibility':
          ?pulumi.Input.mapOptionalInputValue<
            SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigRuleVisibility,
            String
          >(ruleVisibility, (value) => value.wireValue),
      'thresholdConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigThresholdConfig
            >,
            List<Map<String, dynamic>>
          >(
            thresholdConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigThresholdConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enable: pulumi.decodeOptionalInput(map['enable'], pulumi.decodeBool),
      ruleVisibility: pulumi.decodeEnumOptionalInput(
        map['ruleVisibility'],
        SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigRuleVisibility
            .fromValue,
      ),
      thresholdConfigs: pulumi.decodeOptionalInput(
        map['thresholdConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigThresholdConfig
              .fromMap,
        ),
      ),
    );
  }
}
