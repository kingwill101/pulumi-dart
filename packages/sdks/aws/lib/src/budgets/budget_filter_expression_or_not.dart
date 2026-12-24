// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'budget_filter_expression_or_not_cost_categories.dart';
import 'budget_filter_expression_or_not_dimensions.dart';
import 'budget_filter_expression_or_not_tags.dart';

class const BudgetFilterExpressionOrNot({
  /// Cost Categories block.
  final pulumi.Input<BudgetFilterExpressionOrNotCostCategories?>?
  costCategories,

  /// Dimensions block.
  final pulumi.Input<BudgetFilterExpressionOrNotDimensions?>? dimensions,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<BudgetFilterExpressionOrNotTags?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'costCategories':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetFilterExpressionOrNotCostCategories,
            Map<String, dynamic>
          >(costCategories, (value) => value.toMap()),
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetFilterExpressionOrNotDimensions,
            Map<String, dynamic>
          >(dimensions, (value) => value.toMap()),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetFilterExpressionOrNotTags,
            Map<String, dynamic>
          >(tags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      costCategories: pulumi.decodeOptionalObjectInput(
        map['costCategories'],
        BudgetFilterExpressionOrNotCostCategories.fromMap,
      ),
      dimensions: pulumi.decodeOptionalObjectInput(
        map['dimensions'],
        BudgetFilterExpressionOrNotDimensions.fromMap,
      ),
      tags: pulumi.decodeOptionalObjectInput(
        map['tags'],
        BudgetFilterExpressionOrNotTags.fromMap,
      ),
    );
  }
}
