// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'monitor_tag_rule_log_filter.dart';

class const MonitorTagRuleLog({
  /// Whether AAD logs should be sent for the Monitor resource?
  final pulumi.Input<bool?>? aadLogEnabled,

  /// A `filter` block as defined below.
  ///
  /// &gt; **Note:** List of filtering tags to be used for capturing logs. This only takes effect if `resourceLogEnabled` flag is enabled. If empty, all resources will be captured. If only Exclude action is specified, the rules will apply to the list of all available resources. If Include actions are specified, the rules will only include resources with the associated tags.
  final pulumi.Input<List<MonitorTagRuleLogFilter>?>? filters,

  /// Whether Azure resource logs should be sent for the Monitor resource?
  final pulumi.Input<bool?>? resourceLogEnabled,

  /// Whether Azure subscription logs should be sent for the Monitor resource?
  final pulumi.Input<bool?>? subscriptionLogEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadLogEnabled': ?aadLogEnabled,
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<MonitorTagRuleLogFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  MonitorTagRuleLogFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceLogEnabled': ?resourceLogEnabled,
      'subscriptionLogEnabled': ?subscriptionLogEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadLogEnabled: pulumi.decodeOptionalInput(
        map['aadLogEnabled'],
        pulumi.decodeBool,
      ),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, MonitorTagRuleLogFilter.fromMap),
      ),
      resourceLogEnabled: pulumi.decodeOptionalInput(
        map['resourceLogEnabled'],
        pulumi.decodeBool,
      ),
      subscriptionLogEnabled: pulumi.decodeOptionalInput(
        map['subscriptionLogEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
