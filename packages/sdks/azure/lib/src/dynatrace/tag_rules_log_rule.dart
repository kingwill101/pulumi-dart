// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tag_rules_log_rule_filtering_tag.dart';

class const TagRulesLogRule({
  /// Filtering tag for the log rule. A `filteringTag` block as defined below.
  final pulumi.Input<List<TagRulesLogRuleFilteringTag>?>? filteringTags,

  /// Send Activity logs. The default value is `false`.
  final pulumi.Input<bool?>? sendActivityLogsEnabled,

  /// Send Azure Active Directory logs. The default value is `false`.
  final pulumi.Input<bool?>? sendAzureActiveDirectoryLogsEnabled,

  /// Send Subscription logs. The default value is `false`.
  final pulumi.Input<bool?>? sendSubscriptionLogsEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filteringTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagRulesLogRuleFilteringTag>,
            List<Map<String, dynamic>>
          >(
            filteringTags,
            (value) =>
                pulumi.Input.encodeList<
                  TagRulesLogRuleFilteringTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sendActivityLogsEnabled': ?sendActivityLogsEnabled,
      'sendAzureActiveDirectoryLogsEnabled':
          ?sendAzureActiveDirectoryLogsEnabled,
      'sendSubscriptionLogsEnabled': ?sendSubscriptionLogsEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filteringTags: pulumi.decodeOptionalInput(
        map['filteringTags'],
        (value) =>
            pulumi.decodeObjectList(value, TagRulesLogRuleFilteringTag.fromMap),
      ),
      sendActivityLogsEnabled: pulumi.decodeOptionalInput(
        map['sendActivityLogsEnabled'],
        pulumi.decodeBool,
      ),
      sendAzureActiveDirectoryLogsEnabled: pulumi.decodeOptionalInput(
        map['sendAzureActiveDirectoryLogsEnabled'],
        pulumi.decodeBool,
      ),
      sendSubscriptionLogsEnabled: pulumi.decodeOptionalInput(
        map['sendSubscriptionLogsEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
