// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// EventSeries contain information on series of events, i.e. thing that was/is happening continuously for some time.
class const EventSeriesPatch({
  /// Number of occurrences in this series up to the last heartbeat time
  final pulumi.Input<int?>? count,

  /// Time of the last occurrence observed
  final pulumi.Input<String?>? lastObservedTime,

  /// State of this Series: Ongoing or Finished Deprecated. Planned removal for 1.18
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': ?count,
      'lastObservedTime': ?lastObservedTime,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
      lastObservedTime: pulumi.decodeOptionalInput(
        map['lastObservedTime'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
