// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GroupInstanceRefreshPreferencesAlarmSpecification({
  /// List of CloudWatch alarms. If any of these alarms goes into ALARM state, Instance Refresh is failed.
  final pulumi.Input<List<String>?>? alarms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'alarms': ?alarms};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alarms: pulumi.decodeOptionalInput(
        map['alarms'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
