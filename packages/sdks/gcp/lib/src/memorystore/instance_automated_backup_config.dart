// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_automated_backup_config_fixed_frequency_schedule.dart';

class const InstanceAutomatedBackupConfig({
  /// Trigger automated backups at a fixed frequency.
  /// Structure is documented below.
  required final pulumi.Input<
    InstanceAutomatedBackupConfigFixedFrequencySchedule
  >
  fixedFrequencySchedule,

  /// How long to keep automated backups before the backups are deleted.
  /// The value should be between 1 day and 365 days. If not specified, the default value is 35 days.
  /// A duration in seconds with up to nine fractional digits, ending with 's'. Example: "3.5s". The defaultValue is "3024000s"
  required final pulumi.Input<String> retention,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fixedFrequencySchedule':
          pulumi.Input.mapInputValue<
            InstanceAutomatedBackupConfigFixedFrequencySchedule,
            Map<String, dynamic>
          >(fixedFrequencySchedule, (value) => value.toMap()),
      'retention': retention,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fixedFrequencySchedule: pulumi.decodeObjectInput(
        map['fixedFrequencySchedule'],
        InstanceAutomatedBackupConfigFixedFrequencySchedule.fromMap,
      ),
      retention: pulumi.decodeInput(map['retention'], pulumi.decodeString),
    );
  }
}
