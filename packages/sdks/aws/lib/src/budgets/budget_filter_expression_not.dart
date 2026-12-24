// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'budget_filter_expression_not_and.dart';
import 'budget_filter_expression_not_cost_categories.dart';
import 'budget_filter_expression_not_dimensions.dart';
import 'budget_filter_expression_not_not.dart';
import 'budget_filter_expression_not_or.dart';
import 'budget_filter_expression_not_tags.dart';

class const BudgetFilterExpressionNot({
  /// List of filter expressions to combine with AND logic. Each `and` block is one operand and must itself contain exactly one root.
  final pulumi.Input<List<BudgetFilterExpressionNotAnd>?>? ands,

  /// Cost Categories block.
  final pulumi.Input<BudgetFilterExpressionNotCostCategories?>? costCategories,

  /// Dimensions block.
  final pulumi.Input<BudgetFilterExpressionNotDimensions?>? dimensions,

  /// Single filter expression to negate. Must contain exactly one root.
  final pulumi.Input<BudgetFilterExpressionNotNot?>? not,

  /// List of filter expressions to combine with OR logic. Each `or` block is one operand and must itself contain exactly one root.
  final pulumi.Input<List<BudgetFilterExpressionNotOr>?>? ors,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<BudgetFilterExpressionNotTags?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ands':
          ?pulumi.Input.mapOptionalInputValue<
            List<BudgetFilterExpressionNotAnd>,
            List<Map<String, dynamic>>
          >(
            ands,
            (value) =>
                pulumi.Input.encodeList<
                  BudgetFilterExpressionNotAnd,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'costCategories':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetFilterExpressionNotCostCategories,
            Map<String, dynamic>
          >(costCategories, (value) => value.toMap()),
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetFilterExpressionNotDimensions,
            Map<String, dynamic>
          >(dimensions, (value) => value.toMap()),
      'not':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetFilterExpressionNotNot,
            Map<String, dynamic>
          >(not, (value) => value.toMap()),
      'ors':
          ?pulumi.Input.mapOptionalInputValue<
            List<BudgetFilterExpressionNotOr>,
            List<Map<String, dynamic>>
          >(
            ors,
            (value) =>
                pulumi.Input.encodeList<
                  BudgetFilterExpressionNotOr,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetFilterExpressionNotTags,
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
          BudgetFilterExpressionNotAnd.fromMap,
        ),
      ),
      costCategories: pulumi.decodeOptionalObjectInput(
        map['costCategories'],
        BudgetFilterExpressionNotCostCategories.fromMap,
      ),
      dimensions: pulumi.decodeOptionalObjectInput(
        map['dimensions'],
        BudgetFilterExpressionNotDimensions.fromMap,
      ),
      not: pulumi.decodeOptionalObjectInput(
        map['not'],
        BudgetFilterExpressionNotNot.fromMap,
      ),
      ors: pulumi.decodeOptionalInput(
        map['ors'],
        (value) =>
            pulumi.decodeObjectList(value, BudgetFilterExpressionNotOr.fromMap),
      ),
      tags: pulumi.decodeOptionalObjectInput(
        map['tags'],
        BudgetFilterExpressionNotTags.fromMap,
      ),
    );
  }
}
