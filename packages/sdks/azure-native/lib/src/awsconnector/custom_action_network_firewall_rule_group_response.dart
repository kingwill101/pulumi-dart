// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_definition_network_firewall_rule_group_response.dart';

/// Definition of CustomAction
class const CustomActionNetworkFirewallRuleGroupResponse({
  /// Property actionDefinition
  final pulumi.Input<ActionDefinitionNetworkFirewallRuleGroupResponse?>?
  actionDefinition,

  /// Property actionName
  final pulumi.Input<String?>? actionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionDefinition':
          ?pulumi.Input.mapOptionalInputValue<
            ActionDefinitionNetworkFirewallRuleGroupResponse,
            Map<String, dynamic>
          >(actionDefinition, (value) => value.toMap()),
      'actionName': ?actionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionDefinition: pulumi.decodeOptionalObjectInput(
        map['actionDefinition'],
        ActionDefinitionNetworkFirewallRuleGroupResponse.fromMap,
      ),
      actionName: pulumi.decodeOptionalInput(
        map['actionName'],
        pulumi.decodeString,
      ),
    );
  }
}
