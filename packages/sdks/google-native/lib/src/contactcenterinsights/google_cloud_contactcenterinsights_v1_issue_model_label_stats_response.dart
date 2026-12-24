// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Aggregated statistics about an issue model.
class const GoogleCloudContactcenterinsightsV1IssueModelLabelStatsResponse({
  /// Number of conversations the issue model has analyzed at this point in time.
  required final pulumi.Input<String> analyzedConversationsCount,

  /// Statistics on each issue. Key is the issue's resource name.
  required final pulumi.Input<Map<String, String>> issueStats,

  /// Number of analyzed conversations for which no issue was applicable at this point in time.
  required final pulumi.Input<String> unclassifiedConversationsCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analyzedConversationsCount': analyzedConversationsCount,
      'issueStats': issueStats,
      'unclassifiedConversationsCount': unclassifiedConversationsCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analyzedConversationsCount: pulumi.decodeInput(
        map['analyzedConversationsCount'],
        pulumi.decodeString,
      ),
      issueStats: pulumi.decodeInput(
        map['issueStats'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      unclassifiedConversationsCount: pulumi.decodeInput(
        map['unclassifiedConversationsCount'],
        pulumi.decodeString,
      ),
    );
  }
}
