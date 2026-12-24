// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_windows_web_app_backup_schedule.dart';

class const GetWindowsWebAppBackup({
  /// Is the Backup enabled?
  required final pulumi.Input<bool> enabled,

  /// The name of this Windows Web App.
  required final pulumi.Input<String> name,

  /// A `schedule` block as defined below.
  required final pulumi.Input<List<GetWindowsWebAppBackupSchedule>> schedules,

  /// The SAS URL to the container.
  required final pulumi.Input<String> storageAccountUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'name': name,
      'schedules':
          pulumi.Input.mapInputValue<
            List<GetWindowsWebAppBackupSchedule>,
            List<Map<String, dynamic>>
          >(
            schedules,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsWebAppBackupSchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'storageAccountUrl': storageAccountUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      schedules: pulumi.decodeInput(
        map['schedules'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsWebAppBackupSchedule.fromMap,
        ),
      ),
      storageAccountUrl: pulumi.decodeInput(
        map['storageAccountUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
