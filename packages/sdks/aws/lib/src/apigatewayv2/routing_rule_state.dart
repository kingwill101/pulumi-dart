// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'routing_rule_action.dart';
import 'routing_rule_condition.dart';

/// Input properties used for looking up and filtering RoutingRule resources.
class const RoutingRuleState({
  /// Configuration of resulting action based on matching routing rules condition. See below.
  final pulumi.Input<List<RoutingRuleAction>?>? actions,

  /// Conditions configuration. See below.
  final pulumi.Input<List<RoutingRuleCondition>?>? conditions,

  /// Domain name. Must be between 1 and 512 characters in length.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? domainName,

  /// Order of rule evaluation. Priority is evaluated from the lowest value to the highest value. Rules can't have the same priority. Value must be between 1 and 1,000,000.
  final pulumi.Input<int?>? priority,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the Routing Rule.
  final pulumi.Input<String?>? routingRuleArn,

  /// ID of the Routing Rule.
  final pulumi.Input<String?>? routingRuleId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions':
          ?pulumi.Input.mapOptionalInputValue<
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
          ?pulumi.Input.mapOptionalInputValue<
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
      'domainName': ?domainName,
      'priority': ?priority,
      'region': ?region,
      'routingRuleArn': ?routingRuleArn,
      'routingRuleId': ?routingRuleId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeOptionalInput(
        map['actions'],
        (value) => pulumi.decodeObjectList(value, RoutingRuleAction.fromMap),
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(value, RoutingRuleCondition.fromMap),
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      routingRuleArn: pulumi.decodeOptionalInput(
        map['routingRuleArn'],
        pulumi.decodeString,
      ),
      routingRuleId: pulumi.decodeOptionalInput(
        map['routingRuleId'],
        pulumi.decodeString,
      ),
    );
  }
}
