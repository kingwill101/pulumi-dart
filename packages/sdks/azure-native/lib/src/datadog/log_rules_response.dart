// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'filtering_tag_response.dart';

/// Set of rules for sending logs for the Monitor resource.
class const LogRulesResponse({
  /// List of filtering tags to be used for capturing logs. This only takes effect if SendResourceLogs flag is enabled. If empty, all resources will be captured. If only Exclude action is specified, the rules will apply to the list of all available resources. If Include actions are specified, the rules will only include resources with the associated tags.
  final pulumi.Input<List<FilteringTagResponse>?>? filteringTags,

  /// Flag specifying if AAD logs should be sent for the Monitor resource.
  final pulumi.Input<bool?>? sendAadLogs,

  /// Flag specifying if Azure resource logs should be sent for the Monitor resource.
  final pulumi.Input<bool?>? sendResourceLogs,

  /// Flag specifying if Azure subscription logs should be sent for the Monitor resource.
  final pulumi.Input<bool?>? sendSubscriptionLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filteringTags':
          ?pulumi.Input.mapOptionalInputValue<
            List<FilteringTagResponse>,
            List<Map<String, dynamic>>
          >(
            filteringTags,
            (value) =>
                pulumi.Input.encodeList<
                  FilteringTagResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sendAadLogs': ?sendAadLogs,
      'sendResourceLogs': ?sendResourceLogs,
      'sendSubscriptionLogs': ?sendSubscriptionLogs,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filteringTags: pulumi.decodeOptionalInput(
        map['filteringTags'],
        (value) => pulumi.decodeObjectList(value, FilteringTagResponse.fromMap),
      ),
      sendAadLogs: pulumi.decodeOptionalInput(
        map['sendAadLogs'],
        pulumi.decodeBool,
      ),
      sendResourceLogs: pulumi.decodeOptionalInput(
        map['sendResourceLogs'],
        pulumi.decodeBool,
      ),
      sendSubscriptionLogs: pulumi.decodeOptionalInput(
        map['sendSubscriptionLogs'],
        pulumi.decodeBool,
      ),
    );
  }
}
