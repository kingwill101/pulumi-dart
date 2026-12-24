// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetShareSnapshotSchedule({
  /// The name of this Data Share.
  required final pulumi.Input<String> name,

  /// The interval of the synchronization with the source data.
  required final pulumi.Input<String> recurrence,

  /// The synchronization with the source data's start time.
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'recurrence': recurrence,
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      recurrence: pulumi.decodeInput(map['recurrence'], pulumi.decodeString),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
