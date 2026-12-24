// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_firewall_policy_firewall_policy_stateless_custom_action_action_definition.dart';

class const GetFirewallPolicyFirewallPolicyStatelessCustomAction({
  /// Custom action associated with the `actionName`. See `actionDefinition` Block below.
  required final pulumi.Input<
    List<GetFirewallPolicyFirewallPolicyStatelessCustomActionActionDefinition>
  >
  actionDefinitions,

  /// Name of the custom action.
  required final pulumi.Input<String> actionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionDefinitions':
          pulumi.Input.mapInputValue<
            List<
              GetFirewallPolicyFirewallPolicyStatelessCustomActionActionDefinition
            >,
            List<Map<String, dynamic>>
          >(
            actionDefinitions,
            (value) =>
                pulumi.Input.encodeList<
                  GetFirewallPolicyFirewallPolicyStatelessCustomActionActionDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'actionName': actionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionDefinitions: pulumi.decodeInput(
        map['actionDefinitions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFirewallPolicyFirewallPolicyStatelessCustomActionActionDefinition
              .fromMap,
        ),
      ),
      actionName: pulumi.decodeInput(map['actionName'], pulumi.decodeString),
    );
  }
}
