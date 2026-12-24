// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PlanAssociatedAlarm({
  /// Type of alarm. Valid values: `applicationHealth`, `trigger`.
  required final pulumi.Input<String> alarmType,

  /// ARN of the cross-account role to assume.
  final pulumi.Input<String?>? crossAccountRole,

  /// External ID for cross-account role assumption.
  final pulumi.Input<String?>? externalId,

  /// Name of the alarm.
  required final pulumi.Input<String> mapBlockKey,

  /// Resource identifier (ARN) of the CloudWatch alarm.
  required final pulumi.Input<String> resourceIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alarmType': alarmType,
      'crossAccountRole': ?crossAccountRole,
      'externalId': ?externalId,
      'mapBlockKey': mapBlockKey,
      'resourceIdentifier': resourceIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alarmType: pulumi.decodeInput(map['alarmType'], pulumi.decodeString),
      crossAccountRole: pulumi.decodeOptionalInput(
        map['crossAccountRole'],
        pulumi.decodeString,
      ),
      externalId: pulumi.decodeOptionalInput(
        map['externalId'],
        pulumi.decodeString,
      ),
      mapBlockKey: pulumi.decodeInput(map['mapBlockKey'], pulumi.decodeString),
      resourceIdentifier: pulumi.decodeInput(
        map['resourceIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
