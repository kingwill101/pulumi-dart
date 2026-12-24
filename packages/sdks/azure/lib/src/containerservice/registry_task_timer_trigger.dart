// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegistryTaskTimerTrigger({
  /// Should the trigger be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The name which should be used for this trigger.
  required final pulumi.Input<String> name,

  /// The CRON expression for the task schedule.
  required final pulumi.Input<String> schedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'name': name,
      'schedule': schedule,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      schedule: pulumi.decodeInput(map['schedule'], pulumi.decodeString),
    );
  }
}
