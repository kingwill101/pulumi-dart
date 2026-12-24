// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_firewall_policy_stateful_engine_options_flow_timeouts.dart';

class const FirewallPolicyFirewallPolicyStatefulEngineOptions({
  /// Amount of time that can pass without any traffic sent through the firewall before the firewall determines that the connection is idle. See `flowTimeouts` Block below for details.
  final pulumi.Input<
    FirewallPolicyFirewallPolicyStatefulEngineOptionsFlowTimeouts?
  >?
  flowTimeouts,

  /// How to manage the order of stateful rule evaluation for the policy. Default value: `DEFAULT_ACTION_ORDER`. Valid values: `DEFAULT_ACTION_ORDER`, `STRICT_ORDER`.
  final pulumi.Input<String?>? ruleOrder,

  /// How to treat traffic which has broken midstream. Default value: `DROP`. Valid values: `DROP`, `CONTINUE`, `REJECT`.
  final pulumi.Input<String?>? streamExceptionPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'flowTimeouts':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicyFirewallPolicyStatefulEngineOptionsFlowTimeouts,
            Map<String, dynamic>
          >(flowTimeouts, (value) => value.toMap()),
      'ruleOrder': ?ruleOrder,
      'streamExceptionPolicy': ?streamExceptionPolicy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      flowTimeouts: pulumi.decodeOptionalObjectInput(
        map['flowTimeouts'],
        FirewallPolicyFirewallPolicyStatefulEngineOptionsFlowTimeouts.fromMap,
      ),
      ruleOrder: pulumi.decodeOptionalInput(
        map['ruleOrder'],
        pulumi.decodeString,
      ),
      streamExceptionPolicy: pulumi.decodeOptionalInput(
        map['streamExceptionPolicy'],
        pulumi.decodeString,
      ),
    );
  }
}
