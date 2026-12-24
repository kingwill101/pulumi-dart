// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// EventSeries contain information on series of events, i.e. thing that was/is happening continuously for some time. How often to update the EventSeries is up to the event reporters. The default event reporter in "k8s.io/client-go/tools/events/event_broadcaster.go" shows how this struct is updated on heartbeats and can guide customized reporter implementations.
class const EventSeriesPatch({
  /// count is the number of occurrences in this series up to the last heartbeat time.
  final pulumi.Input<int?>? count,

  /// lastObservedTime is the time when last Event from the series was seen before last heartbeat.
  final pulumi.Input<String?>? lastObservedTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': ?count,
      'lastObservedTime': ?lastObservedTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
      lastObservedTime: pulumi.decodeOptionalInput(
        map['lastObservedTime'],
        pulumi.decodeString,
      ),
    );
  }
}
