// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_config_comparison_expression.dart';

/// The filter expression to be used in the report.
class const ReportConfigFilter({
  /// The logical "AND" expression. Must have at least 2 items.
  final pulumi.Input<List<ReportConfigFilter>?>? and,

  /// Has comparison expression for a dimension
  final pulumi.Input<ReportConfigComparisonExpression?>? dimensions,

  /// The logical "OR" expression. Must have at least 2 items.
  final pulumi.Input<List<ReportConfigFilter>?>? or,

  /// Has comparison expression for a tag
  final pulumi.Input<ReportConfigComparisonExpression?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'and':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportConfigFilter>,
            List<Map<String, dynamic>>
          >(
            and,
            (value) =>
                pulumi.Input.encodeList<
                  ReportConfigFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            ReportConfigComparisonExpression,
            Map<String, dynamic>
          >(dimensions, (value) => value.toMap()),
      'or':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportConfigFilter>,
            List<Map<String, dynamic>>
          >(
            or,
            (value) =>
                pulumi.Input.encodeList<
                  ReportConfigFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            ReportConfigComparisonExpression,
            Map<String, dynamic>
          >(tags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      and: pulumi.decodeOptionalInput(
        map['and'],
        (value) => pulumi.decodeObjectList(value, ReportConfigFilter.fromMap),
      ),
      dimensions: pulumi.decodeOptionalObjectInput(
        map['dimensions'],
        ReportConfigComparisonExpression.fromMap,
      ),
      or: pulumi.decodeOptionalInput(
        map['or'],
        (value) => pulumi.decodeObjectList(value, ReportConfigFilter.fromMap),
      ),
      tags: pulumi.decodeOptionalObjectInput(
        map['tags'],
        ReportConfigComparisonExpression.fromMap,
      ),
    );
  }
}
