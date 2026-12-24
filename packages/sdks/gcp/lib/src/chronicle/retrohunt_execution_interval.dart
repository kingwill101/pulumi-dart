// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RetrohuntExecutionInterval({
  /// Optional. Exclusive end of the interval.
  /// If specified, a Timestamp matching this interval will have to be before the
  /// end.
  final pulumi.Input<String?>? endTime,

  /// Optional. Inclusive start of the interval.
  /// If specified, a Timestamp matching this interval will have to be the same
  /// or after the start.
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
