// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_firewall_policy_firewall_policy_policy_variable.dart';
import 'get_firewall_policy_firewall_policy_route53_resolved_ip_validation.dart';
import 'get_firewall_policy_firewall_policy_stateful_engine_option.dart';
import 'get_firewall_policy_firewall_policy_stateful_rule_group_reference.dart';
import 'get_firewall_policy_firewall_policy_stateless_custom_action.dart';
import 'get_firewall_policy_firewall_policy_stateless_rule_group_reference.dart';

class const GetFirewallPolicyFirewallPolicy({
  /// Whether TCP and TLS packets are prevented from reaching destination servers until TLS Inspection has evaluated Server Name Indication (SNI) rules.
  required final pulumi.Input<bool> enableTlsSessionHolding,

  /// Variables used to override default Suricata settings. See `policyVariables` Block below.
  required final pulumi.Input<
    List<GetFirewallPolicyFirewallPolicyPolicyVariable>
  >
  policyVariables,

  /// Resolved IP validation settings, which check that a connection's destination IP address was returned by the Route 53 Resolver in a VPC associated with a DNS Firewall rule group. See `route53ResolvedIpValidation` Block below.
  required final pulumi.Input<
    List<GetFirewallPolicyFirewallPolicyRoute53ResolvedIpValidation>
  >
  route53ResolvedIpValidations,

  /// Set of actions taken on a packet if it does not match any stateful rules in the policy.
  required final pulumi.Input<List<String>> statefulDefaultActions,

  /// Options on how the policy handles stateful rules. See `statefulEngineOptions` Block below.
  required final pulumi.Input<
    List<GetFirewallPolicyFirewallPolicyStatefulEngineOption>
  >
  statefulEngineOptions,

  /// References to the stateful rule groups used in the policy. See `statefulRuleGroupReference` Block below.
  required final pulumi.Input<
    List<GetFirewallPolicyFirewallPolicyStatefulRuleGroupReference>
  >
  statefulRuleGroupReferences,

  /// Custom action definitions available for use in the firewall policy's `statelessDefaultActions`. See `statelessCustomAction` Block below.
  required final pulumi.Input<
    List<GetFirewallPolicyFirewallPolicyStatelessCustomAction>
  >
  statelessCustomActions,

  /// Set of actions taken on a packet if it does not match any of the stateless rules in the policy.
  required final pulumi.Input<List<String>> statelessDefaultActions,

  /// Set of actions taken on a fragmented packet if it does not match any of the stateless rules in the policy.
  required final pulumi.Input<List<String>> statelessFragmentDefaultActions,

  /// References to the stateless rule groups used in the policy. See `statelessRuleGroupReference` Block below.
  required final pulumi.Input<
    List<GetFirewallPolicyFirewallPolicyStatelessRuleGroupReference>
  >
  statelessRuleGroupReferences,

  /// ARN of the TLS Inspection configuration attached to the firewall policy.
  required final pulumi.Input<String> tlsInspectionConfigurationArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableTlsSessionHolding': enableTlsSessionHolding,
      'policyVariables':
          pulumi.Input.mapInputValue<
            List<GetFirewallPolicyFirewallPolicyPolicyVariable>,
            List<Map<String, dynamic>>
          >(
            policyVariables,
            (value) =>
                pulumi.Input.encodeList<
                  GetFirewallPolicyFirewallPolicyPolicyVariable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'route53ResolvedIpValidations':
          pulumi.Input.mapInputValue<
            List<GetFirewallPolicyFirewallPolicyRoute53ResolvedIpValidation>,
            List<Map<String, dynamic>>
          >(
            route53ResolvedIpValidations,
            (value) =>
                pulumi.Input.encodeList<
                  GetFirewallPolicyFirewallPolicyRoute53ResolvedIpValidation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statefulDefaultActions': statefulDefaultActions,
      'statefulEngineOptions':
          pulumi.Input.mapInputValue<
            List<GetFirewallPolicyFirewallPolicyStatefulEngineOption>,
            List<Map<String, dynamic>>
          >(
            statefulEngineOptions,
            (value) =>
                pulumi.Input.encodeList<
                  GetFirewallPolicyFirewallPolicyStatefulEngineOption,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statefulRuleGroupReferences':
          pulumi.Input.mapInputValue<
            List<GetFirewallPolicyFirewallPolicyStatefulRuleGroupReference>,
            List<Map<String, dynamic>>
          >(
            statefulRuleGroupReferences,
            (value) =>
                pulumi.Input.encodeList<
                  GetFirewallPolicyFirewallPolicyStatefulRuleGroupReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statelessCustomActions':
          pulumi.Input.mapInputValue<
            List<GetFirewallPolicyFirewallPolicyStatelessCustomAction>,
            List<Map<String, dynamic>>
          >(
            statelessCustomActions,
            (value) =>
                pulumi.Input.encodeList<
                  GetFirewallPolicyFirewallPolicyStatelessCustomAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statelessDefaultActions': statelessDefaultActions,
      'statelessFragmentDefaultActions': statelessFragmentDefaultActions,
      'statelessRuleGroupReferences':
          pulumi.Input.mapInputValue<
            List<GetFirewallPolicyFirewallPolicyStatelessRuleGroupReference>,
            List<Map<String, dynamic>>
          >(
            statelessRuleGroupReferences,
            (value) =>
                pulumi.Input.encodeList<
                  GetFirewallPolicyFirewallPolicyStatelessRuleGroupReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tlsInspectionConfigurationArn': tlsInspectionConfigurationArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableTlsSessionHolding: pulumi.decodeInput(
        map['enableTlsSessionHolding'],
        pulumi.decodeBool,
      ),
      policyVariables: pulumi.decodeInput(
        map['policyVariables'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFirewallPolicyFirewallPolicyPolicyVariable.fromMap,
        ),
      ),
      route53ResolvedIpValidations: pulumi.decodeInput(
        map['route53ResolvedIpValidations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFirewallPolicyFirewallPolicyRoute53ResolvedIpValidation.fromMap,
        ),
      ),
      statefulDefaultActions: pulumi.decodeInput(
        map['statefulDefaultActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      statefulEngineOptions: pulumi.decodeInput(
        map['statefulEngineOptions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFirewallPolicyFirewallPolicyStatefulEngineOption.fromMap,
        ),
      ),
      statefulRuleGroupReferences: pulumi.decodeInput(
        map['statefulRuleGroupReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFirewallPolicyFirewallPolicyStatefulRuleGroupReference.fromMap,
        ),
      ),
      statelessCustomActions: pulumi.decodeInput(
        map['statelessCustomActions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFirewallPolicyFirewallPolicyStatelessCustomAction.fromMap,
        ),
      ),
      statelessDefaultActions: pulumi.decodeInput(
        map['statelessDefaultActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      statelessFragmentDefaultActions: pulumi.decodeInput(
        map['statelessFragmentDefaultActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      statelessRuleGroupReferences: pulumi.decodeInput(
        map['statelessRuleGroupReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFirewallPolicyFirewallPolicyStatelessRuleGroupReference.fromMap,
        ),
      ),
      tlsInspectionConfigurationArn: pulumi.decodeInput(
        map['tlsInspectionConfigurationArn'],
        pulumi.decodeString,
      ),
    );
  }
}
