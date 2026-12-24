// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cost_category_split_charge_rule_parameter.dart';

class const GetCostCategorySplitChargeRule({
  /// Method that's used to define how to split your source costs across your targets. Valid values are `FIXED`, `PROPORTIONAL`, `EVEN`
  required final pulumi.Input<String> method,

  /// Configuration block for the parameters for a split charge method. This is only required for the `FIXED` method. See below.
  required final pulumi.Input<List<GetCostCategorySplitChargeRuleParameter>>
  parameters,

  /// Cost Category value that you want to split.
  required final pulumi.Input<String> source,

  /// Cost Category values that you want to split costs across. These values can't be used as a source in other split charge rules.
  required final pulumi.Input<List<String>> targets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'method': method,
      'parameters':
          pulumi.Input.mapInputValue<
            List<GetCostCategorySplitChargeRuleParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  GetCostCategorySplitChargeRuleParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'source': source,
      'targets': targets,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      method: pulumi.decodeInput(map['method'], pulumi.decodeString),
      parameters: pulumi.decodeInput(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetCostCategorySplitChargeRuleParameter.fromMap,
        ),
      ),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      targets: pulumi.decodeInput(
        map['targets'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
