// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'budget_filter_expression_and_or_cost_categories.dart';
import 'budget_filter_expression_and_or_dimensions.dart';
import 'budget_filter_expression_and_or_tags.dart';

class const BudgetFilterExpressionAndOr({
  /// Cost Categories block.
  final pulumi.Input<BudgetFilterExpressionAndOrCostCategories?>?
  costCategories,

  /// Dimensions block.
  final pulumi.Input<BudgetFilterExpressionAndOrDimensions?>? dimensions,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<BudgetFilterExpressionAndOrTags?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'costCategories':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetFilterExpressionAndOrCostCategories,
            Map<String, dynamic>
          >(costCategories, (value) => value.toMap()),
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetFilterExpressionAndOrDimensions,
            Map<String, dynamic>
          >(dimensions, (value) => value.toMap()),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetFilterExpressionAndOrTags,
            Map<String, dynamic>
          >(tags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      costCategories: pulumi.decodeOptionalObjectInput(
        map['costCategories'],
        BudgetFilterExpressionAndOrCostCategories.fromMap,
      ),
      dimensions: pulumi.decodeOptionalObjectInput(
        map['dimensions'],
        BudgetFilterExpressionAndOrDimensions.fromMap,
      ),
      tags: pulumi.decodeOptionalObjectInput(
        map['tags'],
        BudgetFilterExpressionAndOrTags.fromMap,
      ),
    );
  }
}
