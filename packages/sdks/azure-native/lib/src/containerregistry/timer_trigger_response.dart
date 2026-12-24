// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The properties of a timer trigger.
class TimerTriggerResponse {
  /// The name of the trigger.
  final pulumi.Input<String> name;

  /// The CRON expression for the task schedule
  final pulumi.Input<String> schedule;

  /// The current status of trigger.
  final pulumi.Input<String?>? status;

  /// Creates a new [TimerTriggerResponse].
  /// [name] The name of the trigger.
  /// [schedule] The CRON expression for the task schedule
  /// [status] The current status of trigger.
  new({
    required this.name,
    required this.schedule,
    pulumi.Input<String?>? status,
  }) : status = status ?? pulumi.Input.fromValue('Enabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'schedule': schedule,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      schedule: pulumi.decodeInput(map['schedule'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
