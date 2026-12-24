// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'insight_filters.dart';

/// {@template pulumi_securityhub_insight_insight_args_doc}
/// The set of arguments for Insight.
/// {@endtemplate}
/// {@macro pulumi_securityhub_insight_insight_args_doc}
class const InsightArgs({
  /// A configuration block including one or more (up to 10 distinct) attributes used to filter the findings included in the insight. The insight only includes findings that match criteria defined in the filters. See filters below for more details.
  required final pulumi.Input<InsightFilters> filters,

  /// The attribute used to group the findings for the insight e.g., if an insight is grouped by `ResourceId`, then the insight produces a list of resource identifiers.
  required final pulumi.Input<String> groupByAttribute,

  /// The name of the custom insight.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          pulumi.Input.mapInputValue<InsightFilters, Map<String, dynamic>>(
            filters,
            (value) => value.toMap(),
          ),
      'groupByAttribute': groupByAttribute,
      'name': ?name,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeObjectInput(map['filters'], InsightFilters.fromMap),
      groupByAttribute: pulumi.decodeInput(
        map['groupByAttribute'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
