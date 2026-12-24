// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A rule that specifies a set of actions and conditions
class const DeliveryRuleResponse({
  /// A list of actions that are executed when all the conditions of a rule are satisfied.
  required final pulumi.Input<List<dynamic>> actions,

  /// A list of conditions that must be matched for the actions to be executed
  final pulumi.Input<List<dynamic>?>? conditions,

  /// Name of the rule
  final pulumi.Input<String?>? name,

  /// The order in which the rules are applied for the endpoint. Possible values {0,1,2,3,………}. A rule with a lesser order will be applied before a rule with a greater order. Rule with order 0 is a special rule. It does not require any condition and actions listed in it will always be applied.
  required final pulumi.Input<int> order,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actions': actions,
      'conditions': ?conditions,
      'name': ?name,
      'order': order,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actions: pulumi.decodeInput(
        map['actions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      order: pulumi.decodeInput(map['order'], pulumi.decodeInt),
    );
  }
}
