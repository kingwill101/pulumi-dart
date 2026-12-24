// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventBusStorageConfiguration({
  /// Number of days events are retained on the event bus.
  required final pulumi.Input<int> retentionPeriodInDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'retentionPeriodInDays': retentionPeriodInDays};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      retentionPeriodInDays: pulumi.decodeInput(
        map['retentionPeriodInDays'],
        pulumi.decodeInt,
      ),
    );
  }
}
