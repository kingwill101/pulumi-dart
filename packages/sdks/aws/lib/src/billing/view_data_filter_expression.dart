// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'view_data_filter_expression_dimensions.dart';
import 'view_data_filter_expression_tag.dart';
import 'view_data_filter_expression_time_range.dart';

class const ViewDataFilterExpression({
  /// Dimension to use for the expression. See `dimensions` below for details.
  final pulumi.Input<ViewDataFilterExpressionDimensions?>? dimensions,

  /// Tags to use for the expression. See `tags` below for details.
  final pulumi.Input<List<ViewDataFilterExpressionTag>?>? tags,

  /// Time range to use for the expression. See `timeRange` below for details.
  final pulumi.Input<ViewDataFilterExpressionTimeRange?>? timeRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            ViewDataFilterExpressionDimensions,
            Map<String, dynamic>
          >(dimensions, (value) => value.toMap()),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<ViewDataFilterExpressionTag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<
                  ViewDataFilterExpressionTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeRange':
          ?pulumi.Input.mapOptionalInputValue<
            ViewDataFilterExpressionTimeRange,
            Map<String, dynamic>
          >(timeRange, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dimensions: pulumi.decodeOptionalObjectInput(
        map['dimensions'],
        ViewDataFilterExpressionDimensions.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) =>
            pulumi.decodeObjectList(value, ViewDataFilterExpressionTag.fromMap),
      ),
      timeRange: pulumi.decodeOptionalObjectInput(
        map['timeRange'],
        ViewDataFilterExpressionTimeRange.fromMap,
      ),
    );
  }
}
