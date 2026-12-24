// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'budget_filter_expression_or_and.dart';
import 'budget_filter_expression_or_cost_categories.dart';
import 'budget_filter_expression_or_dimensions.dart';
import 'budget_filter_expression_or_not.dart';
import 'budget_filter_expression_or_or.dart';
import 'budget_filter_expression_or_tags.dart';

class const BudgetFilterExpressionOr({
  /// List of filter expressions to combine with AND logic. Each `and` block is one operand and must itself contain exactly one root.
  final pulumi.Input<List<BudgetFilterExpressionOrAnd>?>? ands,

  /// Cost Categories block.
  final pulumi.Input<BudgetFilterExpressionOrCostCategories?>? costCategories,

  /// Dimensions block.
  final pulumi.Input<BudgetFilterExpressionOrDimensions?>? dimensions,

  /// Single filter expression to negate. Must contain exactly one root.
  final pulumi.Input<BudgetFilterExpressionOrNot?>? not,

  /// List of filter expressions to combine with OR logic. Each `or` block is one operand and must itself contain exactly one root.
  final pulumi.Input<List<BudgetFilterExpressionOrOr>?>? ors,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<BudgetFilterExpressionOrTags?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ands':
          ?pulumi.Input.mapOptionalInputValue<
            List<BudgetFilterExpressionOrAnd>,
            List<Map<String, dynamic>>
          >(
            ands,
            (value) =>
                pulumi.Input.encodeList<
                  BudgetFilterExpressionOrAnd,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'costCategories':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetFilterExpressionOrCostCategories,
            Map<String, dynamic>
          >(costCategories, (value) => value.toMap()),
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetFilterExpressionOrDimensions,
            Map<String, dynamic>
          >(dimensions, (value) => value.toMap()),
      'not':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetFilterExpressionOrNot,
            Map<String, dynamic>
          >(not, (value) => value.toMap()),
      'ors':
          ?pulumi.Input.mapOptionalInputValue<
            List<BudgetFilterExpressionOrOr>,
            List<Map<String, dynamic>>
          >(
            ors,
            (value) =>
                pulumi.Input.encodeList<
                  BudgetFilterExpressionOrOr,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetFilterExpressionOrTags,
            Map<String, dynamic>
          >(tags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ands: pulumi.decodeOptionalInput(
        map['ands'],
        (value) =>
            pulumi.decodeObjectList(value, BudgetFilterExpressionOrAnd.fromMap),
      ),
      costCategories: pulumi.decodeOptionalObjectInput(
        map['costCategories'],
        BudgetFilterExpressionOrCostCategories.fromMap,
      ),
      dimensions: pulumi.decodeOptionalObjectInput(
        map['dimensions'],
        BudgetFilterExpressionOrDimensions.fromMap,
      ),
      not: pulumi.decodeOptionalObjectInput(
        map['not'],
        BudgetFilterExpressionOrNot.fromMap,
      ),
      ors: pulumi.decodeOptionalInput(
        map['ors'],
        (value) =>
            pulumi.decodeObjectList(value, BudgetFilterExpressionOrOr.fromMap),
      ),
      tags: pulumi.decodeOptionalObjectInput(
        map['tags'],
        BudgetFilterExpressionOrTags.fromMap,
      ),
    );
  }
}
