// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'policy_configuration_igw_firewall_config.dart';
import 'policy_configuration_waf_config.dart';

class PolicyConfiguration {
  /// Internet Gateway Firewall-specific settings. Required for `IGW_FIREWALL` policies. See `igwFirewallConfig` below.
  final pulumi.Input<PolicyConfigurationIgwFirewallConfig?>? igwFirewallConfig;
  /// Whether to automatically remediate noncompliant resources. Must be `true` for `IGW_FIREWALL` policies.
  final pulumi.Input<bool> remediationEnabled;
  /// Whether to automatically remove the resources the service created when they are no longer needed. The service currently only accepts `true`.
  final pulumi.Input<bool> resourcesCleanUp;
  /// AWS WAF-specific settings. Required for `WAF` policies. See `wafConfig` below.
  final pulumi.Input<PolicyConfigurationWafConfig?>? wafConfig;

  /// Creates a new [PolicyConfiguration].
  /// [igwFirewallConfig] Internet Gateway Firewall-specific settings. Required for `IGW_FIREWALL` policies. See `igwFirewallConfig` below.
  /// [remediationEnabled] Whether to automatically remediate noncompliant resources. Must be `true` for `IGW_FIREWALL` policies.
  /// [resourcesCleanUp] Whether to automatically remove the resources the service created when they are no longer needed. The service currently only accepts `true`.
  /// [wafConfig] AWS WAF-specific settings. Required for `WAF` policies. See `wafConfig` below.
  const PolicyConfiguration({
    this.igwFirewallConfig,
    required this.remediationEnabled,
    required this.resourcesCleanUp,
    this.wafConfig,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'igwFirewallConfig': ?pulumi.Input.mapOptionalInputValue<PolicyConfigurationIgwFirewallConfig, Map<String, dynamic>>(igwFirewallConfig, (value) => value.toMap()),
      'remediationEnabled': remediationEnabled,
      'resourcesCleanUp': resourcesCleanUp,
      'wafConfig': ?pulumi.Input.mapOptionalInputValue<PolicyConfigurationWafConfig, Map<String, dynamic>>(wafConfig, (value) => value.toMap()),
    };
  }

  factory PolicyConfiguration.fromMap(Map<String, dynamic> map) {
    return PolicyConfiguration(
      igwFirewallConfig: (() { final guardedValue = map['igwFirewallConfig']; if (guardedValue == null) return null; return pulumi.Input.fromValue(PolicyConfigurationIgwFirewallConfig.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
      remediationEnabled: pulumi.Input.fromValue(map['remediationEnabled'] as bool),
      resourcesCleanUp: pulumi.Input.fromValue(map['resourcesCleanUp'] as bool),
      wafConfig: (() { final guardedValue = map['wafConfig']; if (guardedValue == null) return null; return pulumi.Input.fromValue(PolicyConfigurationWafConfig.fromMap((guardedValue as Map).cast<String, dynamic>())); })(),
    );
  }
}
