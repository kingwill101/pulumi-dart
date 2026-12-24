// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aggregation_function.dart';
import 'breakdown_sort_order.dart';

/// Preview: A breakdown is an aggregation applied to the measures over a specified column. A breakdown can result in multiple series across a category for the provided measure. This is a preview feature and may be subject to change before final release.
class const Breakdown({
  /// The Aggregation function is applied across all data in each breakdown created.
  required final pulumi.Input<AggregationFunction> aggregationFunction,

  /// The name of the column in the dataset containing the breakdown values.
  required final pulumi.Input<String> column,

  /// A limit to the number of breakdowns. If set to zero then all possible breakdowns are applied. The list of breakdowns is dependent on the value of the sort_order field.
  required final pulumi.Input<int> limit,

  /// The sort order is applied to the values of the breakdown column.
  required final pulumi.Input<BreakdownSortOrder> sortOrder,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregationFunction':
          pulumi.Input.mapInputValue<AggregationFunction, Map<String, dynamic>>(
            aggregationFunction,
            (value) => value.toMap(),
          ),
      'column': column,
      'limit': limit,
      'sortOrder': pulumi.Input.mapInputValue<BreakdownSortOrder, String>(
        sortOrder,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregationFunction: pulumi.decodeObjectInput(
        map['aggregationFunction'],
        AggregationFunction.fromMap,
      ),
      column: pulumi.decodeInput(map['column'], pulumi.decodeString),
      limit: pulumi.decodeInput(map['limit'], pulumi.decodeInt),
      sortOrder: pulumi.decodeEnumInput(
        map['sortOrder'],
        BreakdownSortOrder.fromValue,
      ),
    );
  }
}
