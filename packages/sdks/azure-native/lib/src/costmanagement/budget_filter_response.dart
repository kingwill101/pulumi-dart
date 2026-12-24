// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'budget_comparison_expression_response.dart';
import 'budget_filter_properties_response.dart';

/// May be used to filter budgets by user-specified dimensions and/or tags.
///
/// Supported for CategoryType(s): Cost, ReservationUtilization.
class const BudgetFilterResponse({
  /// The logical "AND" expression. Must have at least 2 items.
  ///
  /// Supported for CategoryType(s): Cost.
  final pulumi.Input<List<BudgetFilterPropertiesResponse>?>? and,

  /// Has comparison expression for a dimension.
  ///
  /// Supported for CategoryType(s): Cost, ReservationUtilization.
  ///
  /// Supported dimension names for **CategoryType: ReservationUtilization**
  /// - ReservationId
  /// - ReservedResourceType
  final pulumi.Input<BudgetComparisonExpressionResponse?>? dimensions,

  /// Has comparison expression for a tag.
  ///
  /// Supported for CategoryType(s): Cost.
  final pulumi.Input<BudgetComparisonExpressionResponse?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'and':
          ?pulumi.Input.mapOptionalInputValue<
            List<BudgetFilterPropertiesResponse>,
            List<Map<String, dynamic>>
          >(
            and,
            (value) =>
                pulumi.Input.encodeList<
                  BudgetFilterPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetComparisonExpressionResponse,
            Map<String, dynamic>
          >(dimensions, (value) => value.toMap()),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            BudgetComparisonExpressionResponse,
            Map<String, dynamic>
          >(tags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      and: pulumi.decodeOptionalInput(
        map['and'],
        (value) => pulumi.decodeObjectList(
          value,
          BudgetFilterPropertiesResponse.fromMap,
        ),
      ),
      dimensions: pulumi.decodeOptionalObjectInput(
        map['dimensions'],
        BudgetComparisonExpressionResponse.fromMap,
      ),
      tags: pulumi.decodeOptionalObjectInput(
        map['tags'],
        BudgetComparisonExpressionResponse.fromMap,
      ),
    );
  }
}
