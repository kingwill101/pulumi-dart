// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cost_category_rule_inherited_value.dart';
import 'cost_category_rule_rule.dart';

class const CostCategoryRule({
  /// Configuration block for the value the line item is categorized as if the line item contains the matched dimension. See below.
  final pulumi.Input<CostCategoryRuleInheritedValue?>? inheritedValue,

  /// Configuration block for the `Expression` object used to categorize costs. See below.
  final pulumi.Input<CostCategoryRuleRule?>? rule,

  /// You can define the CostCategoryRule rule type as either `REGULAR` or `INHERITED_VALUE`.
  final pulumi.Input<String?>? type,

  /// Default value for the cost category.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inheritedValue':
          ?pulumi.Input.mapOptionalInputValue<
            CostCategoryRuleInheritedValue,
            Map<String, dynamic>
          >(inheritedValue, (value) => value.toMap()),
      'rule':
          ?pulumi.Input.mapOptionalInputValue<
            CostCategoryRuleRule,
            Map<String, dynamic>
          >(rule, (value) => value.toMap()),
      'type': ?type,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inheritedValue: pulumi.decodeOptionalObjectInput(
        map['inheritedValue'],
        CostCategoryRuleInheritedValue.fromMap,
      ),
      rule: pulumi.decodeOptionalObjectInput(
        map['rule'],
        CostCategoryRuleRule.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
