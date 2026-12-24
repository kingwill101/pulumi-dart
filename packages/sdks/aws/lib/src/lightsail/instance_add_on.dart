// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceAddOn({
  /// Daily time when an automatic snapshot will be created. Must be in HH:00 format, and in an hourly increment and specified in Coordinated Universal Time (UTC). The snapshot will be automatically created between the time specified and up to 45 minutes after.
  required final pulumi.Input<String> snapshotTime,

  /// Status of the add-on. Valid values: `Enabled`, `Disabled`.
  required final pulumi.Input<String> status,

  /// Add-on type. There is currently only one valid type `AutoSnapshot`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'snapshotTime': snapshotTime,
      'status': status,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      snapshotTime: pulumi.decodeInput(
        map['snapshotTime'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
