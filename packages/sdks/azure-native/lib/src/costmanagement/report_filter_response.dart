// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_comparison_expression_response.dart';

/// The filter expression to be used in the report.
class const ReportFilterResponse({
  /// The logical "AND" expression. Must have at least 2 items.
  final pulumi.Input<List<ReportFilterResponse>?>? and,

  /// Has comparison expression for a dimension
  final pulumi.Input<ReportComparisonExpressionResponse?>? dimension,

  /// The logical "NOT" expression.
  final pulumi.Input<ReportFilterResponse?>? not,

  /// The logical "OR" expression. Must have at least 2 items.
  final pulumi.Input<List<ReportFilterResponse>?>? or,

  /// Has comparison expression for a tag
  final pulumi.Input<ReportComparisonExpressionResponse?>? tag,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'and':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportFilterResponse>,
            List<Map<String, dynamic>>
          >(
            and,
            (value) =>
                pulumi.Input.encodeList<
                  ReportFilterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dimension':
          ?pulumi.Input.mapOptionalInputValue<
            ReportComparisonExpressionResponse,
            Map<String, dynamic>
          >(dimension, (value) => value.toMap()),
      'not':
          ?pulumi.Input.mapOptionalInputValue<
            ReportFilterResponse,
            Map<String, dynamic>
          >(not, (value) => value.toMap()),
      'or':
          ?pulumi.Input.mapOptionalInputValue<
            List<ReportFilterResponse>,
            List<Map<String, dynamic>>
          >(
            or,
            (value) =>
                pulumi.Input.encodeList<
                  ReportFilterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tag':
          ?pulumi.Input.mapOptionalInputValue<
            ReportComparisonExpressionResponse,
            Map<String, dynamic>
          >(tag, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      and: pulumi.decodeOptionalInput(
        map['and'],
        (value) => pulumi.decodeObjectList(value, ReportFilterResponse.fromMap),
      ),
      dimension: pulumi.decodeOptionalObjectInput(
        map['dimension'],
        ReportComparisonExpressionResponse.fromMap,
      ),
      not: pulumi.decodeOptionalObjectInput(
        map['not'],
        ReportFilterResponse.fromMap,
      ),
      or: pulumi.decodeOptionalInput(
        map['or'],
        (value) => pulumi.decodeObjectList(value, ReportFilterResponse.fromMap),
      ),
      tag: pulumi.decodeOptionalObjectInput(
        map['tag'],
        ReportComparisonExpressionResponse.fromMap,
      ),
    );
  }
}
