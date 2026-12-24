// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tag_rules_metric_rule_filtering_tag.dart';

class const TagRulesMetricRule({
  /// Filtering tag for the metric rule. A `filteringTag` block as defined below.
  final pulumi.Input<List<TagRulesMetricRuleFilteringTag>?>? filteringTags,

  /// If sending metrics is enabled. The default value is `false`.
  final pulumi.Input<bool?>? sendingMetricsEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filteringTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagRulesMetricRuleFilteringTag>,
            List<Map<String, dynamic>>
          >(
            filteringTags,
            (value) =>
                pulumi.Input.encodeList<
                  TagRulesMetricRuleFilteringTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sendingMetricsEnabled': ?sendingMetricsEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filteringTags: pulumi.decodeOptionalInput(
        map['filteringTags'],
        (value) => pulumi.decodeObjectList(
          value,
          TagRulesMetricRuleFilteringTag.fromMap,
        ),
      ),
      sendingMetricsEnabled: pulumi.decodeOptionalInput(
        map['sendingMetricsEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
