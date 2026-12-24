// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesDiskThrottleFiltersThrottleFilter({
  /// Sets the group name for the throttle filter applied to the disk device.
  required final pulumi.Input<String> group,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'group': group};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(group: pulumi.decodeInput(map['group'], pulumi.decodeString));
  }
}
