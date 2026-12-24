// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'budget_filter_expression_not_and_cost_categories.dart';
import 'budget_filter_expression_not_and_dimensions.dart';
import 'budget_filter_expression_not_and_tags.dart';

class const BudgetFilterExpressionNotAnd({
  /// Cost Categories block.
  final pulumi.Input<BudgetFilterExpressionNotAndCostCategories?>?
  costCategories,

  /// Dimensions block.
  final pulumi.Input<BudgetFilterExpressionNotAndDimensions?>? dimensions,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<BudgetFilterExpressionNotAndTags?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'costCategories':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetFilterExpressionNotAndCostCategories,
            Map<String, dynamic>
          >(costCategories, (value) => value.toMap()),
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetFilterExpressionNotAndDimensions,
            Map<String, dynamic>
          >(dimensions, (value) => value.toMap()),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetFilterExpressionNotAndTags,
            Map<String, dynamic>
          >(tags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      costCategories: pulumi.decodeOptionalObjectInput(
        map['costCategories'],
        BudgetFilterExpressionNotAndCostCategories.fromMap,
      ),
      dimensions: pulumi.decodeOptionalObjectInput(
        map['dimensions'],
        BudgetFilterExpressionNotAndDimensions.fromMap,
      ),
      tags: pulumi.decodeOptionalObjectInput(
        map['tags'],
        BudgetFilterExpressionNotAndTags.fromMap,
      ),
    );
  }
}
