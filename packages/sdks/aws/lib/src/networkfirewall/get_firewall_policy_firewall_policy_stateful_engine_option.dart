// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_firewall_policy_firewall_policy_stateful_engine_option_flow_timeout.dart';

class const GetFirewallPolicyFirewallPolicyStatefulEngineOption({
  /// Amount of time that can pass without any traffic sent through the firewall before the firewall determines that the connection is idle. See `flowTimeouts` Block below.
  required final pulumi.Input<
    List<GetFirewallPolicyFirewallPolicyStatefulEngineOptionFlowTimeout>
  >
  flowTimeouts,

  /// How the order of stateful rule evaluation is managed for the policy.
  required final pulumi.Input<String> ruleOrder,

  /// How traffic that has broken midstream is treated.
  required final pulumi.Input<String> streamExceptionPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'flowTimeouts':
          pulumi.Input.mapInputValue<
            List<
              GetFirewallPolicyFirewallPolicyStatefulEngineOptionFlowTimeout
            >,
            List<Map<String, dynamic>>
          >(
            flowTimeouts,
            (value) =>
                pulumi.Input.encodeList<
                  GetFirewallPolicyFirewallPolicyStatefulEngineOptionFlowTimeout,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ruleOrder': ruleOrder,
      'streamExceptionPolicy': streamExceptionPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      flowTimeouts: pulumi.decodeInput(
        map['flowTimeouts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFirewallPolicyFirewallPolicyStatefulEngineOptionFlowTimeout
              .fromMap,
        ),
      ),
      ruleOrder: pulumi.decodeInput(map['ruleOrder'], pulumi.decodeString),
      streamExceptionPolicy: pulumi.decodeInput(
        map['streamExceptionPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
