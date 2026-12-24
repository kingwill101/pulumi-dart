// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cost_category_rule_inherited_value.dart';
import 'get_cost_category_rule_rule.dart';

class const GetCostCategoryRule({
  /// Configuration block for the value the line item is categorized as if the line item contains the matched dimension. See below.
  required final pulumi.Input<List<GetCostCategoryRuleInheritedValue>>
  inheritedValues,

  /// Configuration block for the `Expression` object used to categorize costs. See below.
  required final pulumi.Input<List<GetCostCategoryRuleRule>> rules,

  /// Parameter type.
  required final pulumi.Input<String> type,

  /// Default value for the cost category.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inheritedValues':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleInheritedValue>,
            List<Map<String, dynamic>>
          >(
            inheritedValues,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleInheritedValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'rules':
          pulumi.Input.mapInputValue<
            List<GetCostCategoryRuleRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategoryRuleRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'type': type,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inheritedValues: pulumi.decodeInput(
        map['inheritedValues'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCostCategoryRuleInheritedValue.fromMap,
        ),
      ),
      rules: pulumi.decodeInput(
        map['rules'],
        (value) =>
            pulumi.decodeObjectList(value, GetCostCategoryRuleRule.fromMap),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
