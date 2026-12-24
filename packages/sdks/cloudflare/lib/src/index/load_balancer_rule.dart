// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'load_balancer_rule_fixed_response.dart';
import 'load_balancer_rule_overrides.dart';

class const LoadBalancerRule({
  /// The condition expressions to evaluate. If the condition evaluates to true, the overrides or fixedResponse in this rule will be applied. An empty condition is always true. For more details on condition expressions, please see https://developers.cloudflare.com/load-balancing/understand-basics/load-balancing-rules/expressions.
  final pulumi.Input<String?>? condition,

  /// Disable this specific rule. It will no longer be evaluated by this load balancer.
  final pulumi.Input<bool?>? disabled,

  /// A collection of fields used to directly respond to the eyeball instead of routing to a pool. If a fixed*response is supplied the rule will be marked as terminates.
  final pulumi.Input<LoadBalancerRuleFixedResponse?>? fixedResponse,

  /// Name of this rule. Only used for human readability.
  final pulumi.Input<String?>? name,

  /// A collection of overrides to apply to the load balancer when this rule's condition is true. All fields are optional.
  final pulumi.Input<LoadBalancerRuleOverrides?>? overrides,

  /// The order in which rules should be executed in relation to each other. Lower values are executed first. Values do not need to be sequential. If all priorities are omitted or zero, the API assigns priorities based on the array order of the rules field.
  final pulumi.Input<int?>? priority,

  /// If this rule's condition is true, this causes rule evaluation to stop after processing this rule.
  final pulumi.Input<bool?>? terminates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'condition': ?condition,
      'disabled': ?disabled,
      'fixedResponse':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerRuleFixedResponse,
            Map<String, dynamic>
          >(fixedResponse, (value) => value.toMap()),
      'name': ?name,
      'overrides':
          ?pulumi.Input.mapOptionalInputValue<
            LoadBalancerRuleOverrides,
            Map<String, dynamic>
          >(overrides, (value) => value.toMap()),
      'priority': ?priority,
      'terminates': ?terminates,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      condition: pulumi.decodeOptionalInput(
        map['condition'],
        pulumi.decodeString,
      ),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      fixedResponse: pulumi.decodeOptionalObjectInput(
        map['fixedResponse'],
        LoadBalancerRuleFixedResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      overrides: pulumi.decodeOptionalObjectInput(
        map['overrides'],
        LoadBalancerRuleOverrides.fromMap,
      ),
      priority: pulumi.decodeOptionalInput(map['priority'], pulumi.decodeInt),
      terminates: pulumi.decodeOptionalInput(
        map['terminates'],
        pulumi.decodeBool,
      ),
    );
  }
}
