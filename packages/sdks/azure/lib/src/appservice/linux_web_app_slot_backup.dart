// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linux_web_app_slot_backup_schedule.dart';

class const LinuxWebAppSlotBackup({
  /// Should this backup job be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The name which should be used for this Backup.
  required final pulumi.Input<String> name,

  /// An `schedule` block as defined below.
  required final pulumi.Input<LinuxWebAppSlotBackupSchedule> schedule,

  /// The SAS URL to the container.
  required final pulumi.Input<String> storageAccountUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'name': name,
      'schedule':
          pulumi.Input.mapInputValue<
            LinuxWebAppSlotBackupSchedule,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
      'storageAccountUrl': storageAccountUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      schedule: pulumi.decodeObjectInput(
        map['schedule'],
        LinuxWebAppSlotBackupSchedule.fromMap,
      ),
      storageAccountUrl: pulumi.decodeInput(
        map['storageAccountUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
