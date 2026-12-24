// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PlanTriggerCondition({
  /// Name of the associated alarm.
  required final pulumi.Input<String> associatedAlarmName,

  /// Condition to check. Valid values: `red`, `green`.
  required final pulumi.Input<String> condition,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'associatedAlarmName': associatedAlarmName,
      'condition': condition,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      associatedAlarmName: pulumi.decodeInput(
        map['associatedAlarmName'],
        pulumi.decodeString,
      ),
      condition: pulumi.decodeInput(map['condition'], pulumi.decodeString),
    );
  }
}
