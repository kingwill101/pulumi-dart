// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zone_tracing_rules_rule_action_parameters.dart';

class const GetZoneTracingRulesRule({
  /// Available values: "set*trace*settings".
  required final pulumi.Input<String> action,
  required final pulumi.Input<GetZoneTracingRulesRuleActionParameters>
  actionParameters,
  required final pulumi.Input<String> description,
  required final pulumi.Input<bool> enabled,

  /// A Rules language expression that selects requests.
  required final pulumi.Input<String> expression,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'actionParameters':
          pulumi.Input.mapInputValue<
            GetZoneTracingRulesRuleActionParameters,
            Map<String, dynamic>
          >(actionParameters, (value) => value.toMap()),
      'description': description,
      'enabled': enabled,
      'expression': expression,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      actionParameters: pulumi.decodeObjectInput(
        map['actionParameters'],
        GetZoneTracingRulesRuleActionParameters.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
    );
  }
}
