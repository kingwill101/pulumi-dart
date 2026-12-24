// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_adaptive_protection_config_layer7_ddos_defense_config_threshold_config.dart';

class const SecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfig({
  /// If set to true, enables CAAP for L7 DDoS detection.
  final pulumi.Input<bool?>? enable,

  /// Rule visibility. Supported values include: "STANDARD", "PREMIUM".
  final pulumi.Input<String?>? ruleVisibility,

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
      'ruleVisibility': ?ruleVisibility,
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
      ruleVisibility: pulumi.decodeOptionalInput(
        map['ruleVisibility'],
        pulumi.decodeString,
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
