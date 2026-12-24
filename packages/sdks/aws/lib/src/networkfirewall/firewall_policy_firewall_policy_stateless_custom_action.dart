// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_firewall_policy_stateless_custom_action_action_definition.dart';

class const FirewallPolicyFirewallPolicyStatelessCustomAction({
  /// Configuration block describing the custom action associated with the `actionName`. See `actionDefinition` Block below for details.
  required final pulumi.Input<
    FirewallPolicyFirewallPolicyStatelessCustomActionActionDefinition
  >
  actionDefinition,

  /// Friendly name of the custom action.
  required final pulumi.Input<String> actionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionDefinition':
          pulumi.Input.mapInputValue<
            FirewallPolicyFirewallPolicyStatelessCustomActionActionDefinition,
            Map<String, dynamic>
          >(actionDefinition, (value) => value.toMap()),
      'actionName': actionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionDefinition: pulumi.decodeObjectInput(
        map['actionDefinition'],
        FirewallPolicyFirewallPolicyStatelessCustomActionActionDefinition
            .fromMap,
      ),
      actionName: pulumi.decodeInput(map['actionName'], pulumi.decodeString),
    );
  }
}
