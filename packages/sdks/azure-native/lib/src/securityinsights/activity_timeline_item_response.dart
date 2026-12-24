// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents Activity timeline item.
class const ActivityTimelineItemResponse({
  /// The grouping bucket end time.
  required final pulumi.Input<String> bucketEndTimeUTC,

  /// The grouping bucket start time.
  required final pulumi.Input<String> bucketStartTimeUTC,

  /// The activity timeline content.
  required final pulumi.Input<String> content,

  /// The time of the first activity in the grouping bucket.
  required final pulumi.Input<String> firstActivityTimeUTC,

  /// The entity query kind
  /// Expected value is 'Activity'.
  required final pulumi.Input<String> kind,

  /// The time of the last activity in the grouping bucket.
  required final pulumi.Input<String> lastActivityTimeUTC,

  /// The activity query id.
  required final pulumi.Input<String> queryId,

  /// The activity timeline title.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketEndTimeUTC': bucketEndTimeUTC,
      'bucketStartTimeUTC': bucketStartTimeUTC,
      'content': content,
      'firstActivityTimeUTC': firstActivityTimeUTC,
      'kind': kind,
      'lastActivityTimeUTC': lastActivityTimeUTC,
      'queryId': queryId,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketEndTimeUTC: pulumi.decodeInput(
        map['bucketEndTimeUTC'],
        pulumi.decodeString,
      ),
      bucketStartTimeUTC: pulumi.decodeInput(
        map['bucketStartTimeUTC'],
        pulumi.decodeString,
      ),
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      firstActivityTimeUTC: pulumi.decodeInput(
        map['firstActivityTimeUTC'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      lastActivityTimeUTC: pulumi.decodeInput(
        map['lastActivityTimeUTC'],
        pulumi.decodeString,
      ),
      queryId: pulumi.decodeInput(map['queryId'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
