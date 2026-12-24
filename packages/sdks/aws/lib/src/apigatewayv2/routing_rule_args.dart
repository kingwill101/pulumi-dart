// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'routing_rule_action.dart';
import 'routing_rule_condition.dart';

/// {@template pulumi_apigatewayv2_routing_rule_routing_rule_args_doc}
/// The set of arguments for RoutingRule.
/// {@endtemplate}
/// {@macro pulumi_apigatewayv2_routing_rule_routing_rule_args_doc}
class const RoutingRuleArgs({
  /// Configuration of resulting action based on matching routing rules condition. See below.
  required final pulumi.Input<List<RoutingRuleAction>> actions,

  /// Conditions configuration. See below.
  required final pulumi.Input<List<RoutingRuleCondition>> conditions,

  /// Domain name. Must be between 1 and 512 characters in length.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<String> domainName,

  /// Order of rule evaluation. Priority is evaluated from the lowest value to the highest value. Rules can't have the same priority. Value must be between 1 and 1,000,000.
  required final pulumi.Input<int> priority,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          pulumi.Input.mapInputValue<
            List<RoutingRuleAction>,
            List<Map<String, dynamic>>
          >(
            actions,
            (value) =>
                pulumi.Input.encodeList<
                  RoutingRuleAction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'conditions':
          pulumi.Input.mapInputValue<
            List<RoutingRuleCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  RoutingRuleCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'domainName': domainName,
      'priority': priority,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(value, RoutingRuleAction.fromMap),
      ),
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(value, RoutingRuleCondition.fromMap),
      ),
      domainName: pulumi.decodeInput(map['domainName'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
