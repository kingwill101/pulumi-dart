// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_config_comparison_expression_response.dart';

/// The filter expression to be used in the report.
class const ReportConfigFilterResponse({
  /// The logical "AND" expression. Must have at least 2 items.
  final pulumi.Input<List<ReportConfigFilterResponse>?>? and,

  /// Has comparison expression for a dimension
  final pulumi.Input<ReportConfigComparisonExpressionResponse?>? dimensions,

  /// The logical "OR" expression. Must have at least 2 items.
  final pulumi.Input<List<ReportConfigFilterResponse>?>? or,

  /// Has comparison expression for a tag
  final pulumi.Input<ReportConfigComparisonExpressionResponse?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'and':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportConfigFilterResponse>,
            List<Map<String, dynamic>>
          >(
            and,
            (value) =>
                pulumi.Input.encodeList<
                  ReportConfigFilterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dimensions':
          ?pulumi.Input.mapOptionalInputValue<
            ReportConfigComparisonExpressionResponse,
            Map<String, dynamic>
          >(dimensions, (value) => value.toMap()),
      'or':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportConfigFilterResponse>,
            List<Map<String, dynamic>>
          >(
            or,
            (value) =>
                pulumi.Input.encodeList<
                  ReportConfigFilterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            ReportConfigComparisonExpressionResponse,
            Map<String, dynamic>
          >(tags, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      and: pulumi.decodeOptionalInput(
        map['and'],
        (value) =>
            pulumi.decodeObjectList(value, ReportConfigFilterResponse.fromMap),
      ),
      dimensions: pulumi.decodeOptionalObjectInput(
        map['dimensions'],
        ReportConfigComparisonExpressionResponse.fromMap,
      ),
      or: pulumi.decodeOptionalInput(
        map['or'],
        (value) =>
            pulumi.decodeObjectList(value, ReportConfigFilterResponse.fromMap),
      ),
      tags: pulumi.decodeOptionalObjectInput(
        map['tags'],
        ReportConfigComparisonExpressionResponse.fromMap,
      ),
    );
  }
}
