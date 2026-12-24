// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_firewall_policy_policy_variables.dart';
import 'firewall_policy_firewall_policy_route53_resolved_ip_validation.dart';
import 'firewall_policy_firewall_policy_stateful_engine_options.dart';
import 'firewall_policy_firewall_policy_stateful_rule_group_reference.dart';
import 'firewall_policy_firewall_policy_stateless_custom_action.dart';
import 'firewall_policy_firewall_policy_stateless_rule_group_reference.dart';

class const FirewallPolicyFirewallPolicy({
  /// Boolean indicating whether to prevent TCP and TLS packets from reaching destination servers until TLS Inspection has evaluated Server Name Indication (SNI) rules. If `true`, `tlsInspectionConfigurationArn` is required. Default value: `false`.
  final pulumi.Input<bool?>? enableTlsSessionHolding,

  /// Variables that you can use to override default Suricata settings in your firewall policy. See `ruleVariables` Block for details.
  final pulumi.Input<FirewallPolicyFirewallPolicyPolicyVariables?>?
  policyVariables,

  /// Resolved IP validation settings, which check that a connection's destination IP address was returned by the Route 53 Resolver in a VPC associated with a DNS Firewall rule group. See `route53ResolvedIpValidation` Block below for details.
  final pulumi.Input<FirewallPolicyFirewallPolicyRoute53ResolvedIpValidation?>?
  route53ResolvedIpValidation,

  /// Set of actions to take on a packet if it does not match any stateful rules in the policy. This can only be specified if the policy has a `statefulEngineOptions` block with a `ruleOrder` value of `STRICT_ORDER`. Value values: `aws:drop_strict`, `aws:drop_established`, `aws:drop_established_app_layer`, `aws:alert_strict`, `aws:alert_established, `aws:alert_established_app_layer`. For more information, see [Strict evaluation order](https://docs.aws.amazon.com/network-firewall/latest/developerguide/suricata-rule-evaluation-order.html#suricata-strict-rule-evaluation-order.html) in the AWS Network Firewall Developer Guide.
  final pulumi.Input<List<String>?>? statefulDefaultActions,

  /// Configuration block that defines options on how the policy handles stateful rules. See `statefulEngineOptions` Block below for details.
  final pulumi.Input<FirewallPolicyFirewallPolicyStatefulEngineOptions?>?
  statefulEngineOptions,

  /// Set of configuration blocks containing references to the stateful rule groups that are used in the policy. See `statefulRuleGroupReference` Block below for details.
  final pulumi.Input<
    List<FirewallPolicyFirewallPolicyStatefulRuleGroupReference>?
  >?
  statefulRuleGroupReferences,

  /// Set of configuration blocks describing the custom action definitions that are available for use in the firewall policy's `statelessDefaultActions`. See `statelessCustomAction` Block below for details.
  final pulumi.Input<List<FirewallPolicyFirewallPolicyStatelessCustomAction>?>?
  statelessCustomActions,

  /// Set of actions to take on a packet if it does not match any of the stateless rules in the policy. You must specify one of the standard actions including: `aws:drop`, `aws:pass`, or `aws:forward_to_sfe`. In addition, you can specify custom actions that are compatible with your standard action choice. If you want non-matching packets to be forwarded for stateful inspection, specify `aws:forward_to_sfe`.
  required final pulumi.Input<List<String>> statelessDefaultActions,

  /// Set of actions to take on a fragmented packet if it does not match any of the stateless rules in the policy. You must specify one of the standard actions including: `aws:drop`, `aws:pass`, or `aws:forward_to_sfe`. In addition, you can specify custom actions that are compatible with your standard action choice. If you want non-matching packets to be forwarded for stateful inspection, specify `aws:forward_to_sfe`.
  required final pulumi.Input<List<String>> statelessFragmentDefaultActions,

  /// Set of configuration blocks containing references to the stateless rule groups that are used in the policy. See `statelessRuleGroupReference` Block below for details.
  final pulumi.Input<
    List<FirewallPolicyFirewallPolicyStatelessRuleGroupReference>?
  >?
  statelessRuleGroupReferences,

  /// ARN of the TLS Inspection policy to attach to the FW Policy.  This must be added at creation of the resource per AWS documentation. "You can only add a TLS inspection configuration to a new policy, not to an existing policy."  This cannot be removed from a FW Policy.
  final pulumi.Input<String?>? tlsInspectionConfigurationArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableTlsSessionHolding': ?enableTlsSessionHolding,
      'policyVariables':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicyFirewallPolicyPolicyVariables,
            Map<String, dynamic>
          >(policyVariables, (value) => value.toMap()),
      'route53ResolvedIpValidation':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicyFirewallPolicyRoute53ResolvedIpValidation,
            Map<String, dynamic>
          >(route53ResolvedIpValidation, (value) => value.toMap()),
      'statefulDefaultActions': ?statefulDefaultActions,
      'statefulEngineOptions':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicyFirewallPolicyStatefulEngineOptions,
            Map<String, dynamic>
          >(statefulEngineOptions, (value) => value.toMap()),
      'statefulRuleGroupReferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallPolicyFirewallPolicyStatefulRuleGroupReference>,
            List<Map<String, dynamic>>
          >(
            statefulRuleGroupReferences,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyFirewallPolicyStatefulRuleGroupReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statelessCustomActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallPolicyFirewallPolicyStatelessCustomAction>,
            List<Map<String, dynamic>>
          >(
            statelessCustomActions,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyFirewallPolicyStatelessCustomAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statelessDefaultActions': statelessDefaultActions,
      'statelessFragmentDefaultActions': statelessFragmentDefaultActions,
      'statelessRuleGroupReferences':
          ?pulumi.Input.mapOptionalInputValue<
            List<FirewallPolicyFirewallPolicyStatelessRuleGroupReference>,
            List<Map<String, dynamic>>
          >(
            statelessRuleGroupReferences,
            (value) =>
                pulumi.Input.encodeList<
                  FirewallPolicyFirewallPolicyStatelessRuleGroupReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tlsInspectionConfigurationArn': ?tlsInspectionConfigurationArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableTlsSessionHolding: pulumi.decodeOptionalInput(
        map['enableTlsSessionHolding'],
        pulumi.decodeBool,
      ),
      policyVariables: pulumi.decodeOptionalObjectInput(
        map['policyVariables'],
        FirewallPolicyFirewallPolicyPolicyVariables.fromMap,
      ),
      route53ResolvedIpValidation: pulumi.decodeOptionalObjectInput(
        map['route53ResolvedIpValidation'],
        FirewallPolicyFirewallPolicyRoute53ResolvedIpValidation.fromMap,
      ),
      statefulDefaultActions: pulumi.decodeOptionalInput(
        map['statefulDefaultActions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      statefulEngineOptions: pulumi.decodeOptionalObjectInput(
        map['statefulEngineOptions'],
        FirewallPolicyFirewallPolicyStatefulEngineOptions.fromMap,
      ),
      statefulRuleGroupReferences: pulumi.decodeOptionalInput(
        map['statefulRuleGroupReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyFirewallPolicyStatefulRuleGroupReference.fromMap,
        ),
      ),
      statelessCustomActions: pulumi.decodeOptionalInput(
        map['statelessCustomActions'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyFirewallPolicyStatelessCustomAction.fromMap,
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
      statelessRuleGroupReferences: pulumi.decodeOptionalInput(
        map['statelessRuleGroupReferences'],
        (value) => pulumi.decodeObjectList(
          value,
          FirewallPolicyFirewallPolicyStatelessRuleGroupReference.fromMap,
        ),
      ),
      tlsInspectionConfigurationArn: pulumi.decodeOptionalInput(
        map['tlsInspectionConfigurationArn'],
        pulumi.decodeString,
      ),
    );
  }
}
