// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_gateway_rule_condition_match_principals_any_of.dart';

class const AgentcoreGatewayRuleConditionMatchPrincipals({
  /// Between 1 and 100 principal entry blocks.
  final pulumi.Input<List<AgentcoreGatewayRuleConditionMatchPrincipalsAnyOf>?>?
  anyOfs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anyOfs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentcoreGatewayRuleConditionMatchPrincipalsAnyOf>,
            List<Map<String, dynamic>>
          >(
            anyOfs,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreGatewayRuleConditionMatchPrincipalsAnyOf,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anyOfs: pulumi.decodeOptionalInput(
        map['anyOfs'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreGatewayRuleConditionMatchPrincipalsAnyOf.fromMap,
        ),
      ),
    );
  }
}
