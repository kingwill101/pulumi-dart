// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegionAutoscalerAutoscalingPolicyScalingSchedule({
  /// A description of a scaling schedule.
  final pulumi.Input<String?>? description,

  /// A boolean value that specifies if a scaling schedule can influence autoscaler recommendations. If set to true, then a scaling schedule has no effect.
  final pulumi.Input<bool?>? disabled,

  /// The duration of time intervals (in seconds) for which this scaling schedule will be running. The minimum allowed value is 300.
  required final pulumi.Input<int> durationSec,

  /// Minimum number of VM instances that autoscaler will recommend in time intervals starting according to schedule.
  required final pulumi.Input<int> minRequiredReplicas,

  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> name,

  /// The start timestamps of time intervals when this scaling schedule should provide a scaling signal. This field uses the extended cron format (with an optional year field).
  required final pulumi.Input<String> schedule,

  /// The time zone to be used when interpreting the schedule. The value of this field must be a time zone name from the tz database: http://en.wikipedia.org/wiki/Tz_database.
  final pulumi.Input<String?>? timeZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'disabled': ?disabled,
      'durationSec': durationSec,
      'minRequiredReplicas': minRequiredReplicas,
      'name': name,
      'schedule': schedule,
      'timeZone': ?timeZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disabled: pulumi.decodeOptionalInput(map['disabled'], pulumi.decodeBool),
      durationSec: pulumi.decodeInput(map['durationSec'], pulumi.decodeInt),
      minRequiredReplicas: pulumi.decodeInput(
        map['minRequiredReplicas'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      schedule: pulumi.decodeInput(map['schedule'], pulumi.decodeString),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
    );
  }
}
