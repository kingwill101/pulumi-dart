// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_security_policy_adaptive_protection_config_auto_deploy_config.dart';
import 'get_security_policy_adaptive_protection_config_layer7_ddos_defense_config.dart';

class const GetSecurityPolicyAdaptiveProtectionConfig({
  /// Auto Deploy Config of this security policy
  required final pulumi.Input<
    List<GetSecurityPolicyAdaptiveProtectionConfigAutoDeployConfig>
  >
  autoDeployConfigs,

  /// Layer 7 DDoS Defense Config of this security policy
  required final pulumi.Input<
    List<GetSecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfig>
  >
  layer7DdosDefenseConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDeployConfigs':
          pulumi.Input.mapInputValue<
            List<GetSecurityPolicyAdaptiveProtectionConfigAutoDeployConfig>,
            List<Map<String, dynamic>>
          >(
            autoDeployConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityPolicyAdaptiveProtectionConfigAutoDeployConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'layer7DdosDefenseConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetSecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfig
            >,
            List<Map<String, dynamic>>
          >(
            layer7DdosDefenseConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoDeployConfigs: pulumi.decodeInput(
        map['autoDeployConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityPolicyAdaptiveProtectionConfigAutoDeployConfig.fromMap,
        ),
      ),
      layer7DdosDefenseConfigs: pulumi.decodeInput(
        map['layer7DdosDefenseConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityPolicyAdaptiveProtectionConfigLayer7DdosDefenseConfig
              .fromMap,
        ),
      ),
    );
  }
}
