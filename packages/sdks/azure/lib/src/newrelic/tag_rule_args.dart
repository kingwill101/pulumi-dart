// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tag_rule_log_tag_filter.dart';
import 'tag_rule_metric_tag_filter.dart';

/// {@template pulumi_newrelic_tag_rule_tag_rule_args_doc}
/// The set of arguments for TagRule.
/// {@endtemplate}
/// {@macro pulumi_newrelic_tag_rule_tag_rule_args_doc}
class const TagRuleArgs({
  /// Whether activity logs from Azure resources should be sent for the Monitor resource. Defaults to `false`.
  final pulumi.Input<bool?>? activityLogEnabled,

  /// Whether Azure Active Directory logs should be sent for the Monitor resource. Defaults to `false`.
  final pulumi.Input<bool?>? azureActiveDirectoryLogEnabled,

  /// A `logTagFilter` block as defined below.
  final pulumi.Input<List<TagRuleLogTagFilter>?>? logTagFilters,

  /// Whether metrics should be sent for the Monitor resource. Defaults to `false`.
  final pulumi.Input<bool?>? metricEnabled,

  /// A `metricTagFilter` block as defined below.
  final pulumi.Input<List<TagRuleMetricTagFilter>?>? metricTagFilters,

  /// Specifies the ID of the New Relic Monitor this Tag Rule should be created within. Changing this forces a new Azure Native New Relic Tag Rule to be created.
  required final pulumi.Input<String> monitorId,

  /// Whether subscription logs should be sent for the Monitor resource. Defaults to `false`.
  final pulumi.Input<bool?>? subscriptionLogEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activityLogEnabled': ?activityLogEnabled,
      'azureActiveDirectoryLogEnabled': ?azureActiveDirectoryLogEnabled,
      'logTagFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagRuleLogTagFilter>,
            List<Map<String, dynamic>>
          >(
            logTagFilters,
            (value) =>
                pulumi.Input.encodeList<
                  TagRuleLogTagFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'metricEnabled': ?metricEnabled,
      'metricTagFilters':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagRuleMetricTagFilter>,
            List<Map<String, dynamic>>
          >(
            metricTagFilters,
            (value) =>
                pulumi.Input.encodeList<
                  TagRuleMetricTagFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'monitorId': monitorId,
      'subscriptionLogEnabled': ?subscriptionLogEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activityLogEnabled: pulumi.decodeOptionalInput(
        map['activityLogEnabled'],
        pulumi.decodeBool,
      ),
      azureActiveDirectoryLogEnabled: pulumi.decodeOptionalInput(
        map['azureActiveDirectoryLogEnabled'],
        pulumi.decodeBool,
      ),
      logTagFilters: pulumi.decodeOptionalInput(
        map['logTagFilters'],
        (value) => pulumi.decodeObjectList(value, TagRuleLogTagFilter.fromMap),
      ),
      metricEnabled: pulumi.decodeOptionalInput(
        map['metricEnabled'],
        pulumi.decodeBool,
      ),
      metricTagFilters: pulumi.decodeOptionalInput(
        map['metricTagFilters'],
        (value) =>
            pulumi.decodeObjectList(value, TagRuleMetricTagFilter.fromMap),
      ),
      monitorId: pulumi.decodeInput(map['monitorId'], pulumi.decodeString),
      subscriptionLogEnabled: pulumi.decodeOptionalInput(
        map['subscriptionLogEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
