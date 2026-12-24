// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_elasticsearch_log_filtering_tag.dart';

class const GetElasticsearchLog({
  /// A list of `filteringTag` blocks as defined above.
  required final pulumi.Input<List<GetElasticsearchLogFilteringTag>>
  filteringTags,

  /// Should the Azure Activity Logs should be sent to the Elasticsearch cluster?
  required final pulumi.Input<bool> sendActivityLogs,

  /// Should the AzureAD Logs should be sent to the Elasticsearch cluster?
  required final pulumi.Input<bool> sendAzureadLogs,

  /// Should the Azure Subscription Logs should be sent to the Elasticsearch cluster?
  required final pulumi.Input<bool> sendSubscriptionLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filteringTags':
          pulumi.Input.mapInputValue<
            List<GetElasticsearchLogFilteringTag>,
            List<Map<String, dynamic>>
          >(
            filteringTags,
            (value) =>
                pulumi.Input.encodeList<
                  GetElasticsearchLogFilteringTag,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sendActivityLogs': sendActivityLogs,
      'sendAzureadLogs': sendAzureadLogs,
      'sendSubscriptionLogs': sendSubscriptionLogs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filteringTags: pulumi.decodeInput(
        map['filteringTags'],
        (value) => pulumi.decodeObjectList(
          value,
          GetElasticsearchLogFilteringTag.fromMap,
        ),
      ),
      sendActivityLogs: pulumi.decodeInput(
        map['sendActivityLogs'],
        pulumi.decodeBool,
      ),
      sendAzureadLogs: pulumi.decodeInput(
        map['sendAzureadLogs'],
        pulumi.decodeBool,
      ),
      sendSubscriptionLogs: pulumi.decodeInput(
        map['sendSubscriptionLogs'],
        pulumi.decodeBool,
      ),
    );
  }
}
