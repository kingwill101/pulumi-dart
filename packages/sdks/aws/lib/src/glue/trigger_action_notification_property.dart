// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TriggerActionNotificationProperty({
  /// After a job run starts, the number of minutes to wait before sending a job run delay notification.
  final pulumi.Input<int?>? notifyDelayAfter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'notifyDelayAfter': ?notifyDelayAfter};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      notifyDelayAfter: pulumi.decodeOptionalInput(
        map['notifyDelayAfter'],
        pulumi.decodeInt,
      ),
    );
  }
}
