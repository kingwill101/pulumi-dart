// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DbInstanceDbBackupConfiguration({
  /// Cron expression defining the backup schedule. Required when `type` is `CUSTOM_SCHEDULE` and must not be set otherwise.
  final pulumi.Input<String?>? customSchedule,

  /// Whether this automated backup configuration is enabled.
  required final pulumi.Input<bool> enabled,

  /// Number of days to retain automated backups. Valid values are `1` to `365`.
  required final pulumi.Input<int> retentionDays,

  /// Automated backup schedule type. Valid values are `HOURLY`, `DAILY`, `WEEKLY`, `MONTHLY`, `CUSTOM_SCHEDULE`, and `CONTINUOUS`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customSchedule': ?customSchedule,
      'enabled': enabled,
      'retentionDays': retentionDays,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customSchedule: pulumi.decodeOptionalInput(
        map['customSchedule'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      retentionDays: pulumi.decodeInput(map['retentionDays'], pulumi.decodeInt),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
