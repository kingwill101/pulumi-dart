// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_service_backup_schedule.dart';

class const AppServiceBackup({
  /// Is this Backup enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Specifies the name for this Backup.
  required final pulumi.Input<String> name,

  /// A `schedule` block as defined below.
  required final pulumi.Input<AppServiceBackupSchedule> schedule,

  /// The SAS URL to a Storage Container where Backups should be saved.
  required final pulumi.Input<String> storageAccountUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'name': name,
      'schedule':
          pulumi.Input.mapInputValue<
            AppServiceBackupSchedule,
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
        AppServiceBackupSchedule.fromMap,
      ),
      storageAccountUrl: pulumi.decodeInput(
        map['storageAccountUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
