// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'get_firewall_policy_firewall_policy_stateful_engine_option_flow_timeout.dart';

class GetFirewallPolicyFirewallPolicyStatefulEngineOption {
  /// Amount of time that can pass without any traffic sent through the firewall before the firewall determines that the connection is idle. See `flowTimeouts` Block below.
  final pulumi.Input<List<GetFirewallPolicyFirewallPolicyStatefulEngineOptionFlowTimeout>> flowTimeouts;
  /// How the order of stateful rule evaluation is managed for the policy.
  final pulumi.Input<String> ruleOrder;
  /// How traffic that has broken midstream is treated.
  final pulumi.Input<String> streamExceptionPolicy;

  /// Creates a new [GetFirewallPolicyFirewallPolicyStatefulEngineOption].
  /// [flowTimeouts] Amount of time that can pass without any traffic sent through the firewall before the firewall determines that the connection is idle. See `flowTimeouts` Block below.
  /// [ruleOrder] How the order of stateful rule evaluation is managed for the policy.
  /// [streamExceptionPolicy] How traffic that has broken midstream is treated.
  const GetFirewallPolicyFirewallPolicyStatefulEngineOption({
    required this.flowTimeouts,
    required this.ruleOrder,
    required this.streamExceptionPolicy,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'flowTimeouts': pulumi.Input.mapInputValue<List<GetFirewallPolicyFirewallPolicyStatefulEngineOptionFlowTimeout>, List<Map<String, dynamic>>>(flowTimeouts, (value) => pulumi.Input.encodeList<GetFirewallPolicyFirewallPolicyStatefulEngineOptionFlowTimeout, Map<String, dynamic>>(value, (value) => value.toMap())),
      'ruleOrder': ruleOrder,
      'streamExceptionPolicy': streamExceptionPolicy,
    };
  }

  factory GetFirewallPolicyFirewallPolicyStatefulEngineOption.fromMap(Map<String, dynamic> map) {
    return GetFirewallPolicyFirewallPolicyStatefulEngineOption(
      flowTimeouts: pulumi.Input.fromValue(pulumi.Input.decodeList<GetFirewallPolicyFirewallPolicyStatefulEngineOptionFlowTimeout>(map['flowTimeouts']!, (value) => GetFirewallPolicyFirewallPolicyStatefulEngineOptionFlowTimeout.fromMap((value as Map).cast<String, dynamic>()))),
      ruleOrder: pulumi.Input.fromValue(map['ruleOrder'] as String),
      streamExceptionPolicy: pulumi.Input.fromValue(map['streamExceptionPolicy'] as String),
    );
  }
}
