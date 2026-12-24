// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'budget_filter_expression_and_and.dart';
import 'budget_filter_expression_and_cost_categories.dart';
import 'budget_filter_expression_and_dimensions.dart';
import 'budget_filter_expression_and_not.dart';
import 'budget_filter_expression_and_or.dart';
import 'budget_filter_expression_and_tags.dart';

class const BudgetFilterExpressionAnd({
  /// List of filter expressions to combine with AND logic. Each `and` block is one operand and must itself contain exactly one root.
  final pulumi.Input<List<BudgetFilterExpressionAndAnd>?>? ands,

  /// Cost Categories block.
  final pulumi.Input<BudgetFilterExpressionAndCostCategories?>? costCategories,

  /// Dimensions block.
  final pulumi.Input<BudgetFilterExpressionAndDimensions?>? dimensions,

  /// Single filter expression to negate. Must contain exactly one root.
  final pulumi.Input<BudgetFilterExpressionAndNot?>? not,

  /// List of filter expressions to combine with OR logic. Each `or` block is one operand and must itself contain exactly one root.
  final pulumi.Input<List<BudgetFilterExpressionAndOr>?>? ors,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<BudgetFilterExpressionAndTags?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ands':
          ?pulumi.Input.mapOptionalInputValue<
            List<BudgetFilterExpressionAndAnd>,
            List<Map<String, dynamic>>
          >(
            ands,
            (value) =>
                pulumi.Input.encodeList<
                  BudgetFilterExpressionAndAnd,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'costCategories':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetFilterExpressionAndCostCategories,
            Map<String, dynamic>
          >(costCategories, (value) => value.toMap()),
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetFilterExpressionAndDimensions,
            Map<String, dynamic>
          >(dimensions, (value) => value.toMap()),
      'not':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetFilterExpressionAndNot,
            Map<String, dynamic>
          >(not, (value) => value.toMap()),
      'ors':
          ?pulumi.Input.mapOptionalInputValue<
            List<BudgetFilterExpressionAndOr>,
            List<Map<String, dynamic>>
          >(
            ors,
            (value) =>
                pulumi.Input.encodeList<
                  BudgetFilterExpressionAndOr,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetFilterExpressionAndTags,
            Map<String, dynamic>
          >(tags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ands: pulumi.decodeOptionalInput(
        map['ands'],
        (value) => pulumi.decodeObjectList(
          value,
          BudgetFilterExpressionAndAnd.fromMap,
        ),
      ),
      costCategories: pulumi.decodeOptionalObjectInput(
        map['costCategories'],
        BudgetFilterExpressionAndCostCategories.fromMap,
      ),
      dimensions: pulumi.decodeOptionalObjectInput(
        map['dimensions'],
        BudgetFilterExpressionAndDimensions.fromMap,
      ),
      not: pulumi.decodeOptionalObjectInput(
        map['not'],
        BudgetFilterExpressionAndNot.fromMap,
      ),
      ors: pulumi.decodeOptionalInput(
        map['ors'],
        (value) =>
            pulumi.decodeObjectList(value, BudgetFilterExpressionAndOr.fromMap),
      ),
      tags: pulumi.decodeOptionalObjectInput(
        map['tags'],
        BudgetFilterExpressionAndTags.fromMap,
      ),
    );
  }
}
