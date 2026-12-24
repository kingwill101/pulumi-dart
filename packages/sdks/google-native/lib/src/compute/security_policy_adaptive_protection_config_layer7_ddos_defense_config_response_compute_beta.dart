// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_adaptive_protection_config_layer7_ddos_defense_config_threshold_config_response_compute_beta.dart';

/// Configuration options for L7 DDoS detection. This field is only supported in Global Security Policies of type CLOUD_ARMOR.
class const SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigResponseComputeBeta({
  /// If set to true, enables CAAP for L7 DDoS detection. This field is only supported in Global Security Policies of type CLOUD_ARMOR.
  required final pulumi.Input<bool> enable,

  /// Rule visibility can be one of the following: STANDARD - opaque rules. (default) PREMIUM - transparent rules. This field is only supported in Global Security Policies of type CLOUD_ARMOR.
  required final pulumi.Input<String> ruleVisibility,

  /// Configuration options for layer7 adaptive protection for various customizable thresholds.
  required final pulumi.Input<
    List<
      SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigThresholdConfigResponseComputeBeta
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
              SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigThresholdConfigResponseComputeBeta
            >,
            List<Map<String, dynamic>>
          >(
            thresholdConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigThresholdConfigResponseComputeBeta,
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
          SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfigThresholdConfigResponseComputeBeta
              .fromMap,
        ),
      ),
    );
  }
}
