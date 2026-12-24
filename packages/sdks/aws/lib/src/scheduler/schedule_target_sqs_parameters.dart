// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduleTargetSqsParameters({
  /// FIFO message group ID to use as the target.
  final pulumi.Input<String?>? messageGroupId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'messageGroupId': ?messageGroupId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      messageGroupId: pulumi.decodeOptionalInput(
        map['messageGroupId'],
        pulumi.decodeString,
      ),
    );
  }
}
