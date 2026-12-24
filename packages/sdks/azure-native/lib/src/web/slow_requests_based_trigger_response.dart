// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Trigger based on request execution time.
class const SlowRequestsBasedTriggerResponse({
  /// Request Count.
  final pulumi.Input<int?>? count,

  /// Request Path.
  final pulumi.Input<String?>? path,

  /// Time interval.
  final pulumi.Input<String?>? timeInterval,

  /// Time taken.
  final pulumi.Input<String?>? timeTaken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'count': ?count,
      'path': ?path,
      'timeInterval': ?timeInterval,
      'timeTaken': ?timeTaken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
      timeInterval: pulumi.decodeOptionalInput(
        map['timeInterval'],
        pulumi.decodeString,
      ),
      timeTaken: pulumi.decodeOptionalInput(
        map['timeTaken'],
        pulumi.decodeString,
      ),
    );
  }
}
