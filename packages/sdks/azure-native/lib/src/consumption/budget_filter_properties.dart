// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'budget_comparison_expression.dart';

/// The Dimensions or Tags to filter a budget by.
class const BudgetFilterProperties({
  /// Has comparison expression for a dimension
  final pulumi.Input<BudgetComparisonExpression?>? dimensions,

  /// Has comparison expression for a tag
  final pulumi.Input<BudgetComparisonExpression?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetComparisonExpression,
            Map<String, dynamic>
          >(dimensions, (value) => value.toMap()),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetComparisonExpression,
            Map<String, dynamic>
          >(tags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimensions: pulumi.decodeOptionalObjectInput(
        map['dimensions'],
        BudgetComparisonExpression.fromMap,
      ),
      tags: pulumi.decodeOptionalObjectInput(
        map['tags'],
        BudgetComparisonExpression.fromMap,
      ),
    );
  }
}
