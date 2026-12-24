// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'elasticsearch_logs_filtering_tag.dart';

class const ElasticsearchLogs({
  /// A list of `filteringTag` blocks as defined above.
  final pulumi.Input<List<ElasticsearchLogsFilteringTag>?>? filteringTags,

  /// Specifies if the Azure Activity Logs should be sent to the Elasticsearch cluster. Defaults to `false`.
  final pulumi.Input<bool?>? sendActivityLogs,

  /// Specifies if the AzureAD Logs should be sent to the Elasticsearch cluster. Defaults to `false`.
  final pulumi.Input<bool?>? sendAzureadLogs,

  /// Specifies if the Azure Subscription Logs should be sent to the Elasticsearch cluster. Defaults to `false`.
  final pulumi.Input<bool?>? sendSubscriptionLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filteringTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<ElasticsearchLogsFilteringTag>,
            List<Map<String, dynamic>>
          >(
            filteringTags,
            (value) =>
                pulumi.Input.encodeList<
                  ElasticsearchLogsFilteringTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sendActivityLogs': ?sendActivityLogs,
      'sendAzureadLogs': ?sendAzureadLogs,
      'sendSubscriptionLogs': ?sendSubscriptionLogs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filteringTags: pulumi.decodeOptionalInput(
        map['filteringTags'],
        (value) => pulumi.decodeObjectList(
          value,
          ElasticsearchLogsFilteringTag.fromMap,
        ),
      ),
      sendActivityLogs: pulumi.decodeOptionalInput(
        map['sendActivityLogs'],
        pulumi.decodeBool,
      ),
      sendAzureadLogs: pulumi.decodeOptionalInput(
        map['sendAzureadLogs'],
        pulumi.decodeBool,
      ),
      sendSubscriptionLogs: pulumi.decodeOptionalInput(
        map['sendSubscriptionLogs'],
        pulumi.decodeBool,
      ),
    );
  }
}
