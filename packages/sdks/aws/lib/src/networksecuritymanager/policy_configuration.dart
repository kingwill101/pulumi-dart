// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_configuration_igw_firewall_config.dart';
import 'policy_configuration_waf_config.dart';

class const PolicyConfiguration({
  /// Internet Gateway Firewall-specific settings. Required for `IGW_FIREWALL` policies. See `igwFirewallConfig` below.
  final pulumi.Input<PolicyConfigurationIgwFirewallConfig?>? igwFirewallConfig,

  /// Whether to automatically remediate noncompliant resources. Must be `true` for `IGW_FIREWALL` policies.
  required final pulumi.Input<bool> remediationEnabled,

  /// Whether to automatically remove the resources the service created when they are no longer needed. The service currently only accepts `true`.
  required final pulumi.Input<bool> resourcesCleanUp,

  /// AWS WAF-specific settings. Required for `WAF` policies. See `wafConfig` below.
  final pulumi.Input<PolicyConfigurationWafConfig?>? wafConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'igwFirewallConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyConfigurationIgwFirewallConfig,
            Map<String, dynamic>
          >(igwFirewallConfig, (value) => value.toMap()),
      'remediationEnabled': remediationEnabled,
      'resourcesCleanUp': resourcesCleanUp,
      'wafConfig':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyConfigurationWafConfig,
            Map<String, dynamic>
          >(wafConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      igwFirewallConfig: pulumi.decodeOptionalObjectInput(
        map['igwFirewallConfig'],
        PolicyConfigurationIgwFirewallConfig.fromMap,
      ),
      remediationEnabled: pulumi.decodeInput(
        map['remediationEnabled'],
        pulumi.decodeBool,
      ),
      resourcesCleanUp: pulumi.decodeInput(
        map['resourcesCleanUp'],
        pulumi.decodeBool,
      ),
      wafConfig: pulumi.decodeOptionalObjectInput(
        map['wafConfig'],
        PolicyConfigurationWafConfig.fromMap,
      ),
    );
  }
}
