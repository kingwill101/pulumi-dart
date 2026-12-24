// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_action_gateway_endpoint_version_policy_rule.dart';

class const GetActionGatewayEndpointVersionPolicy({
  /// Action for calls no rule matches: allow, ask, or deny. Empty means ask.
  required final pulumi.Input<String> defaultAction,

  /// Rules for specific tools and toolbelts, in the order the configuration lists them
  required final pulumi.Input<List<GetActionGatewayEndpointVersionPolicyRule>>
  rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultAction': defaultAction,
      'rules':
          pulumi.Input.mapInputValue<
            List<GetActionGatewayEndpointVersionPolicyRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  GetActionGatewayEndpointVersionPolicyRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultAction: pulumi.decodeInput(
        map['defaultAction'],
        pulumi.decodeString,
      ),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetActionGatewayEndpointVersionPolicyRule.fromMap,
        ),
      ),
    );
  }
}
