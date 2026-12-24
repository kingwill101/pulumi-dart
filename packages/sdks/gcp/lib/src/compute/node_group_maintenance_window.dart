// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NodeGroupMaintenanceWindow({
  /// instances.start time of the window. This must be in UTC format that resolves to one of 00:00, 04:00, 08:00, 12:00, 16:00, or 20:00. For example, both 13:00-5 and 08:00 are valid.
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'startTime': startTime};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
