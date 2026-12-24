// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Time interval that the query actually executed on.
class const EntityInsightItemResponseQueryTimeInterval({
  /// Insight query end time
  final pulumi.Input<String?>? endTime,

  /// Insight query start time
  final pulumi.Input<String?>? startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'endTime': ?endTime, 'startTime': ?startTime};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
    );
  }
}
