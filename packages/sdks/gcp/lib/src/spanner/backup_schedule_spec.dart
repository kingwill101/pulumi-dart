// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_schedule_spec_cron_spec.dart';

class const BackupScheduleSpec({
  /// Cron style schedule specification..
  /// Structure is documented below.
  final pulumi.Input<BackupScheduleSpecCronSpec?>? cronSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cronSpec':
          ?pulumi.Input.mapOptionalInputValue<
            BackupScheduleSpecCronSpec,
            Map<String, dynamic>
          >(cronSpec, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cronSpec: pulumi.decodeOptionalObjectInput(
        map['cronSpec'],
        BackupScheduleSpecCronSpec.fromMap,
      ),
    );
  }
}
