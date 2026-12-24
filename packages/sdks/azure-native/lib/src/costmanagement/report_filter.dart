// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_comparison_expression.dart';

/// The filter expression to be used in the report.
class const ReportFilter({
  /// The logical "AND" expression. Must have at least 2 items.
  final pulumi.Input<List<ReportFilter>?>? and,

  /// Has comparison expression for a dimension
  final pulumi.Input<ReportComparisonExpression?>? dimension,

  /// The logical "NOT" expression.
  final pulumi.Input<ReportFilter?>? not,

  /// The logical "OR" expression. Must have at least 2 items.
  final pulumi.Input<List<ReportFilter>?>? or,

  /// Has comparison expression for a tag
  final pulumi.Input<ReportComparisonExpression?>? tag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'and':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportFilter>,
            List<Map<String, dynamic>>
          >(
            and,
            (value) =>
                pulumi.Input.encodeList<ReportFilter, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'dimension':
          ?pulumi.Input.mapOptionalInputValue<
            ReportComparisonExpression,
            Map<String, dynamic>
          >(dimension, (value) => value.toMap()),
      'not':
          ?pulumi.Input.mapOptionalInputValue<
            ReportFilter,
            Map<String, dynamic>
          >(not, (value) => value.toMap()),
      'or':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportFilter>,
            List<Map<String, dynamic>>
          >(
            or,
            (value) =>
                pulumi.Input.encodeList<ReportFilter, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tag':
          ?pulumi.Input.mapOptionalInputValue<
            ReportComparisonExpression,
            Map<String, dynamic>
          >(tag, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      and: pulumi.decodeOptionalInput(
        map['and'],
        (value) => pulumi.decodeObjectList(value, ReportFilter.fromMap),
      ),
      dimension: pulumi.decodeOptionalObjectInput(
        map['dimension'],
        ReportComparisonExpression.fromMap,
      ),
      not: pulumi.decodeOptionalObjectInput(map['not'], ReportFilter.fromMap),
      or: pulumi.decodeOptionalInput(
        map['or'],
        (value) => pulumi.decodeObjectList(value, ReportFilter.fromMap),
      ),
      tag: pulumi.decodeOptionalObjectInput(
        map['tag'],
        ReportComparisonExpression.fromMap,
      ),
    );
  }
}
