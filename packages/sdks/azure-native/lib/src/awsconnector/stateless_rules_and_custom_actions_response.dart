// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_action_network_firewall_rule_group_response.dart';
import 'stateless_rule_response.dart';

/// Definition of StatelessRulesAndCustomActions
class const StatelessRulesAndCustomActionsResponse({
  /// Property customActions
  final pulumi.Input<List<CustomActionNetworkFirewallRuleGroupResponse>?>?
  customActions,

  /// Property statelessRules
  final pulumi.Input<List<StatelessRuleResponse>?>? statelessRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<CustomActionNetworkFirewallRuleGroupResponse>,
            List<Map<String, dynamic>>
          >(
            customActions,
            (value) =>
                pulumi.Input.encodeList<
                  CustomActionNetworkFirewallRuleGroupResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'statelessRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<StatelessRuleResponse>,
            List<Map<String, dynamic>>
          >(
            statelessRules,
            (value) =>
                pulumi.Input.encodeList<
                  StatelessRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customActions: pulumi.decodeOptionalInput(
        map['customActions'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomActionNetworkFirewallRuleGroupResponse.fromMap,
        ),
      ),
      statelessRules: pulumi.decodeOptionalInput(
        map['statelessRules'],
        (value) =>
            pulumi.decodeObjectList(value, StatelessRuleResponse.fromMap),
      ),
    );
  }
}
