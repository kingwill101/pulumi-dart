// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduleTargetKinesisParameters({
  /// Specifies the shard to which EventBridge Scheduler sends the event. Up to 256 characters.
  required final pulumi.Input<String> partitionKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'partitionKey': partitionKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      partitionKey: pulumi.decodeInput(
        map['partitionKey'],
        pulumi.decodeString,
      ),
    );
  }
}
