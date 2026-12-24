// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_gateway_endpoint_version_policy_rule.dart';

class const ActionGatewayEndpointVersionPolicy({
  /// The action for calls that no rule matches: `allow`, `ask`, or `deny`. Empty means `ask`.
  final pulumi.Input<String?>? defaultAction,

  /// Rules for specific tools and toolbelts, in the order the configuration lists them. Each rule supports:
  final pulumi.Input<List<ActionGatewayEndpointVersionPolicyRule>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultAction': ?defaultAction,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActionGatewayEndpointVersionPolicyRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  ActionGatewayEndpointVersionPolicyRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultAction: pulumi.decodeOptionalInput(
        map['defaultAction'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          ActionGatewayEndpointVersionPolicyRule.fromMap,
        ),
      ),
    );
  }
}
