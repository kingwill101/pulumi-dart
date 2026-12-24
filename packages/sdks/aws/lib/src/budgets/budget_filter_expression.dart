// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'budget_filter_expression_and.dart';
import 'budget_filter_expression_cost_categories.dart';
import 'budget_filter_expression_dimensions.dart';
import 'budget_filter_expression_not.dart';
import 'budget_filter_expression_or.dart';
import 'budget_filter_expression_tags.dart';

class const BudgetFilterExpression({
  /// List of filter expressions to combine with AND logic. Each `and` block is one operand and must itself contain exactly one root.
  final pulumi.Input<List<BudgetFilterExpressionAnd>?>? ands,

  /// Cost Categories block.
  final pulumi.Input<BudgetFilterExpressionCostCategories?>? costCategories,

  /// Dimensions block.
  final pulumi.Input<BudgetFilterExpressionDimensions?>? dimensions,

  /// Single filter expression to negate. Must contain exactly one root.
  final pulumi.Input<BudgetFilterExpressionNot?>? not,

  /// List of filter expressions to combine with OR logic. Each `or` block is one operand and must itself contain exactly one root.
  final pulumi.Input<List<BudgetFilterExpressionOr>?>? ors,

  /// Tags block.
  final pulumi.Input<BudgetFilterExpressionTags?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ands':
          ?pulumi.Input.mapOptionalInputValue<
            List<BudgetFilterExpressionAnd>,
            List<Map<String, dynamic>>
          >(
            ands,
            (value) =>
                pulumi.Input.encodeList<
                  BudgetFilterExpressionAnd,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'costCategories':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetFilterExpressionCostCategories,
            Map<String, dynamic>
          >(costCategories, (value) => value.toMap()),
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetFilterExpressionDimensions,
            Map<String, dynamic>
          >(dimensions, (value) => value.toMap()),
      'not':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetFilterExpressionNot,
            Map<String, dynamic>
          >(not, (value) => value.toMap()),
      'ors':
          ?pulumi.Input.mapOptionalInputValue<
            List<BudgetFilterExpressionOr>,
            List<Map<String, dynamic>>
          >(
            ors,
            (value) =>
                pulumi.Input.encodeList<
                  BudgetFilterExpressionOr,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetFilterExpressionTags,
            Map<String, dynamic>
          >(tags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ands: pulumi.decodeOptionalInput(
        map['ands'],
        (value) =>
            pulumi.decodeObjectList(value, BudgetFilterExpressionAnd.fromMap),
      ),
      costCategories: pulumi.decodeOptionalObjectInput(
        map['costCategories'],
        BudgetFilterExpressionCostCategories.fromMap,
      ),
      dimensions: pulumi.decodeOptionalObjectInput(
        map['dimensions'],
        BudgetFilterExpressionDimensions.fromMap,
      ),
      not: pulumi.decodeOptionalObjectInput(
        map['not'],
        BudgetFilterExpressionNot.fromMap,
      ),
      ors: pulumi.decodeOptionalInput(
        map['ors'],
        (value) =>
            pulumi.decodeObjectList(value, BudgetFilterExpressionOr.fromMap),
      ),
      tags: pulumi.decodeOptionalObjectInput(
        map['tags'],
        BudgetFilterExpressionTags.fromMap,
      ),
    );
  }
}
