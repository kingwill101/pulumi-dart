// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'get_firewall_policy_firewall_policy_policy_variable.dart';
import 'get_firewall_policy_firewall_policy_route53_resolved_ip_validation.dart';
import 'get_firewall_policy_firewall_policy_stateful_engine_option.dart';
import 'get_firewall_policy_firewall_policy_stateful_rule_group_reference.dart';
import 'get_firewall_policy_firewall_policy_stateless_custom_action.dart';
import 'get_firewall_policy_firewall_policy_stateless_rule_group_reference.dart';

class GetFirewallPolicyFirewallPolicy {
  /// Whether TCP and TLS packets are prevented from reaching destination servers until TLS Inspection has evaluated Server Name Indication (SNI) rules.
  final pulumi.Input<bool> enableTlsSessionHolding;
  /// Variables used to override default Suricata settings. See `policyVariables` Block below.
  final pulumi.Input<List<GetFirewallPolicyFirewallPolicyPolicyVariable>> policyVariables;
  /// Resolved IP validation settings, which check that a connection's destination IP address was returned by the Route 53 Resolver in a VPC associated with a DNS Firewall rule group. See `route53ResolvedIpValidation` Block below.
  final pulumi.Input<List<GetFirewallPolicyFirewallPolicyRoute53ResolvedIpValidation>> route53ResolvedIpValidations;
  /// Set of actions taken on a packet if it does not match any stateful rules in the policy.
  final pulumi.Input<List<String>> statefulDefaultActions;
  /// Options on how the policy handles stateful rules. See `statefulEngineOptions` Block below.
  final pulumi.Input<List<GetFirewallPolicyFirewallPolicyStatefulEngineOption>> statefulEngineOptions;
  /// References to the stateful rule groups used in the policy. See `statefulRuleGroupReference` Block below.
  final pulumi.Input<List<GetFirewallPolicyFirewallPolicyStatefulRuleGroupReference>> statefulRuleGroupReferences;
  /// Custom action definitions available for use in the firewall policy's `statelessDefaultActions`. See `statelessCustomAction` Block below.
  final pulumi.Input<List<GetFirewallPolicyFirewallPolicyStatelessCustomAction>> statelessCustomActions;
  /// Set of actions taken on a packet if it does not match any of the stateless rules in the policy.
  final pulumi.Input<List<String>> statelessDefaultActions;
  /// Set of actions taken on a fragmented packet if it does not match any of the stateless rules in the policy.
  final pulumi.Input<List<String>> statelessFragmentDefaultActions;
  /// References to the stateless rule groups used in the policy. See `statelessRuleGroupReference` Block below.
  final pulumi.Input<List<GetFirewallPolicyFirewallPolicyStatelessRuleGroupReference>> statelessRuleGroupReferences;
  /// ARN of the TLS Inspection configuration attached to the firewall policy.
  final pulumi.Input<String> tlsInspectionConfigurationArn;

  /// Creates a new [GetFirewallPolicyFirewallPolicy].
  /// [enableTlsSessionHolding] Whether TCP and TLS packets are prevented from reaching destination servers until TLS Inspection has evaluated Server Name Indication (SNI) rules.
  /// [policyVariables] Variables used to override default Suricata settings. See `policyVariables` Block below.
  /// [route53ResolvedIpValidations] Resolved IP validation settings, which check that a connection's destination IP address was returned by the Route 53 Resolver in a VPC associated with a DNS Firewall rule group. See `route53ResolvedIpValidation` Block below.
  /// [statefulDefaultActions] Set of actions taken on a packet if it does not match any stateful rules in the policy.
  /// [statefulEngineOptions] Options on how the policy handles stateful rules. See `statefulEngineOptions` Block below.
  /// [statefulRuleGroupReferences] References to the stateful rule groups used in the policy. See `statefulRuleGroupReference` Block below.
  /// [statelessCustomActions] Custom action definitions available for use in the firewall policy's `statelessDefaultActions`. See `statelessCustomAction` Block below.
  /// [statelessDefaultActions] Set of actions taken on a packet if it does not match any of the stateless rules in the policy.
  /// [statelessFragmentDefaultActions] Set of actions taken on a fragmented packet if it does not match any of the stateless rules in the policy.
  /// [statelessRuleGroupReferences] References to the stateless rule groups used in the policy. See `statelessRuleGroupReference` Block below.
  /// [tlsInspectionConfigurationArn] ARN of the TLS Inspection configuration attached to the firewall policy.
  const GetFirewallPolicyFirewallPolicy({
    required this.enableTlsSessionHolding,
    required this.policyVariables,
    required this.route53ResolvedIpValidations,
    required this.statefulDefaultActions,
    required this.statefulEngineOptions,
    required this.statefulRuleGroupReferences,
    required this.statelessCustomActions,
    required this.statelessDefaultActions,
    required this.statelessFragmentDefaultActions,
    required this.statelessRuleGroupReferences,
    required this.tlsInspectionConfigurationArn,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableTlsSessionHolding': enableTlsSessionHolding,
      'policyVariables': pulumi.Input.mapInputValue<List<GetFirewallPolicyFirewallPolicyPolicyVariable>, List<Map<String, dynamic>>>(policyVariables, (value) => pulumi.Input.encodeList<GetFirewallPolicyFirewallPolicyPolicyVariable, Map<String, dynamic>>(value, (value) => value.toMap())),
      'route53ResolvedIpValidations': pulumi.Input.mapInputValue<List<GetFirewallPolicyFirewallPolicyRoute53ResolvedIpValidation>, List<Map<String, dynamic>>>(route53ResolvedIpValidations, (value) => pulumi.Input.encodeList<GetFirewallPolicyFirewallPolicyRoute53ResolvedIpValidation, Map<String, dynamic>>(value, (value) => value.toMap())),
      'statefulDefaultActions': statefulDefaultActions,
      'statefulEngineOptions': pulumi.Input.mapInputValue<List<GetFirewallPolicyFirewallPolicyStatefulEngineOption>, List<Map<String, dynamic>>>(statefulEngineOptions, (value) => pulumi.Input.encodeList<GetFirewallPolicyFirewallPolicyStatefulEngineOption, Map<String, dynamic>>(value, (value) => value.toMap())),
      'statefulRuleGroupReferences': pulumi.Input.mapInputValue<List<GetFirewallPolicyFirewallPolicyStatefulRuleGroupReference>, List<Map<String, dynamic>>>(statefulRuleGroupReferences, (value) => pulumi.Input.encodeList<GetFirewallPolicyFirewallPolicyStatefulRuleGroupReference, Map<String, dynamic>>(value, (value) => value.toMap())),
      'statelessCustomActions': pulumi.Input.mapInputValue<List<GetFirewallPolicyFirewallPolicyStatelessCustomAction>, List<Map<String, dynamic>>>(statelessCustomActions, (value) => pulumi.Input.encodeList<GetFirewallPolicyFirewallPolicyStatelessCustomAction, Map<String, dynamic>>(value, (value) => value.toMap())),
      'statelessDefaultActions': statelessDefaultActions,
      'statelessFragmentDefaultActions': statelessFragmentDefaultActions,
      'statelessRuleGroupReferences': pulumi.Input.mapInputValue<List<GetFirewallPolicyFirewallPolicyStatelessRuleGroupReference>, List<Map<String, dynamic>>>(statelessRuleGroupReferences, (value) => pulumi.Input.encodeList<GetFirewallPolicyFirewallPolicyStatelessRuleGroupReference, Map<String, dynamic>>(value, (value) => value.toMap())),
      'tlsInspectionConfigurationArn': tlsInspectionConfigurationArn,
    };
  }

  factory GetFirewallPolicyFirewallPolicy.fromMap(Map<String, dynamic> map) {
    return GetFirewallPolicyFirewallPolicy(
      enableTlsSessionHolding: pulumi.Input.fromValue(map['enableTlsSessionHolding'] as bool),
      policyVariables: pulumi.Input.fromValue(pulumi.Input.decodeList<GetFirewallPolicyFirewallPolicyPolicyVariable>(map['policyVariables']!, (value) => GetFirewallPolicyFirewallPolicyPolicyVariable.fromMap((value as Map).cast<String, dynamic>()))),
      route53ResolvedIpValidations: pulumi.Input.fromValue(pulumi.Input.decodeList<GetFirewallPolicyFirewallPolicyRoute53ResolvedIpValidation>(map['route53ResolvedIpValidations']!, (value) => GetFirewallPolicyFirewallPolicyRoute53ResolvedIpValidation.fromMap((value as Map).cast<String, dynamic>()))),
      statefulDefaultActions: pulumi.Input.fromValue((map['statefulDefaultActions'] as List).cast<String>()),
      statefulEngineOptions: pulumi.Input.fromValue(pulumi.Input.decodeList<GetFirewallPolicyFirewallPolicyStatefulEngineOption>(map['statefulEngineOptions']!, (value) => GetFirewallPolicyFirewallPolicyStatefulEngineOption.fromMap((value as Map).cast<String, dynamic>()))),
      statefulRuleGroupReferences: pulumi.Input.fromValue(pulumi.Input.decodeList<GetFirewallPolicyFirewallPolicyStatefulRuleGroupReference>(map['statefulRuleGroupReferences']!, (value) => GetFirewallPolicyFirewallPolicyStatefulRuleGroupReference.fromMap((value as Map).cast<String, dynamic>()))),
      statelessCustomActions: pulumi.Input.fromValue(pulumi.Input.decodeList<GetFirewallPolicyFirewallPolicyStatelessCustomAction>(map['statelessCustomActions']!, (value) => GetFirewallPolicyFirewallPolicyStatelessCustomAction.fromMap((value as Map).cast<String, dynamic>()))),
      statelessDefaultActions: pulumi.Input.fromValue((map['statelessDefaultActions'] as List).cast<String>()),
      statelessFragmentDefaultActions: pulumi.Input.fromValue((map['statelessFragmentDefaultActions'] as List).cast<String>()),
      statelessRuleGroupReferences: pulumi.Input.fromValue(pulumi.Input.decodeList<GetFirewallPolicyFirewallPolicyStatelessRuleGroupReference>(map['statelessRuleGroupReferences']!, (value) => GetFirewallPolicyFirewallPolicyStatelessRuleGroupReference.fromMap((value as Map).cast<String, dynamic>()))),
      tlsInspectionConfigurationArn: pulumi.Input.fromValue(map['tlsInspectionConfigurationArn'] as String),
    );
  }
}
