// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Incident additional data property bag.
class const IncidentAdditionalDataResponse({
  /// List of product names of alerts in the incident
  required final pulumi.Input<List<String>> alertProductNames,

  /// The number of alerts in the incident
  required final pulumi.Input<int> alertsCount,

  /// The number of bookmarks in the incident
  required final pulumi.Input<int> bookmarksCount,

  /// The number of comments in the incident
  required final pulumi.Input<int> commentsCount,

  /// The provider incident url to the incident in Microsoft 365 Defender portal
  required final pulumi.Input<String> providerIncidentUrl,

  /// The tactics associated with incident
  required final pulumi.Input<List<String>> tactics,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertProductNames': alertProductNames,
      'alertsCount': alertsCount,
      'bookmarksCount': bookmarksCount,
      'commentsCount': commentsCount,
      'providerIncidentUrl': providerIncidentUrl,
      'tactics': tactics,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertProductNames: pulumi.decodeInput(
        map['alertProductNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      alertsCount: pulumi.decodeInput(map['alertsCount'], pulumi.decodeInt),
      bookmarksCount: pulumi.decodeInput(
        map['bookmarksCount'],
        pulumi.decodeInt,
      ),
      commentsCount: pulumi.decodeInput(map['commentsCount'], pulumi.decodeInt),
      providerIncidentUrl: pulumi.decodeInput(
        map['providerIncidentUrl'],
        pulumi.decodeString,
      ),
      tactics: pulumi.decodeInput(
        map['tactics'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
