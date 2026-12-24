// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'windows_web_app_slot_backup_schedule.dart';

class const WindowsWebAppSlotBackup({
  /// Should this backup job be enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The name which should be used for this Backup.
  required final pulumi.Input<String> name,

  /// A `schedule` block as defined below.
  required final pulumi.Input<WindowsWebAppSlotBackupSchedule> schedule,

  /// The SAS URL to the container.
  required final pulumi.Input<String> storageAccountUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'name': name,
      'schedule':
          pulumi.Input.mapInputValue<
            WindowsWebAppSlotBackupSchedule,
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
        WindowsWebAppSlotBackupSchedule.fromMap,
      ),
      storageAccountUrl: pulumi.decodeInput(
        map['storageAccountUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
