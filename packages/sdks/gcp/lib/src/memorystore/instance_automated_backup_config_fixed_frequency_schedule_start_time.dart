// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceAutomatedBackupConfigFixedFrequencyScheduleStartTime({
  /// Hours of day in 24 hour format. Should be from 0 to 23.
  /// An API may choose to allow the value "24:00:00" for scenarios like business closing time.
  required final pulumi.Input<int> hours,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'hours': hours};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(hours: pulumi.decodeInput(map['hours'], pulumi.decodeInt));
  }
}
