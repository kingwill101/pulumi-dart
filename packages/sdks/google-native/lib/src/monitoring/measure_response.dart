// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'aggregation_function_response.dart';

/// Preview: A chart measure for an SQL query. This is applied over the y-axis. This is a preview feature and may be subject to change before final release.
class const MeasureResponse({
  /// The aggregation function applied to the input column. This must not be set to "none" unless binning is disabled on the dimension. The aggregation function is used to group points on the dimension bins.
  required final pulumi.Input<AggregationFunctionResponse> aggregationFunction,

  /// The column name within in the dataset used for the measure.
  required final pulumi.Input<String> column,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregationFunction':
          pulumi.Input.mapInputValue<
            AggregationFunctionResponse,
            Map<String, dynamic>
          >(aggregationFunction, (value) => value.toMap()),
      'column': column,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregationFunction: pulumi.decodeObjectInput(
        map['aggregationFunction'],
        AggregationFunctionResponse.fromMap,
      ),
      column: pulumi.decodeInput(map['column'], pulumi.decodeString),
    );
  }
}
