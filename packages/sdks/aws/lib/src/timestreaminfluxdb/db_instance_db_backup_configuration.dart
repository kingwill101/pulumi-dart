// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class DbInstanceDbBackupConfiguration {
  /// Cron expression defining the backup schedule. Required when `type` is `CUSTOM_SCHEDULE` and must not be set otherwise.
  final pulumi.Input<String?>? customSchedule;
  /// Whether this automated backup configuration is enabled.
  final pulumi.Input<bool> enabled;
  /// Number of days to retain automated backups. Valid values are `1` to `365`.
  final pulumi.Input<int> retentionDays;
  /// Automated backup schedule type. Valid values are `HOURLY`, `DAILY`, `WEEKLY`, `MONTHLY`, `CUSTOM_SCHEDULE`, and `CONTINUOUS`.
  final pulumi.Input<String> type;

  /// Creates a new [DbInstanceDbBackupConfiguration].
  /// [customSchedule] Cron expression defining the backup schedule. Required when `type` is `CUSTOM_SCHEDULE` and must not be set otherwise.
  /// [enabled] Whether this automated backup configuration is enabled.
  /// [retentionDays] Number of days to retain automated backups. Valid values are `1` to `365`.
  /// [type] Automated backup schedule type. Valid values are `HOURLY`, `DAILY`, `WEEKLY`, `MONTHLY`, `CUSTOM_SCHEDULE`, and `CONTINUOUS`.
  const DbInstanceDbBackupConfiguration({
    this.customSchedule,
    required this.enabled,
    required this.retentionDays,
    required this.type,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customSchedule': ?customSchedule,
      'enabled': enabled,
      'retentionDays': retentionDays,
      'type': type,
    };
  }

  factory DbInstanceDbBackupConfiguration.fromMap(Map<String, dynamic> map) {
    return DbInstanceDbBackupConfiguration(
      customSchedule: (() { final guardedValue = map['customSchedule']; if (guardedValue == null) return null; return pulumi.Input.fromValue(guardedValue as String); })(),
      enabled: pulumi.Input.fromValue(map['enabled'] as bool),
      retentionDays: pulumi.Input.fromValue(((value) { final number = value as num; final integer = number.toInt(); if (number != integer) { throw FormatException('Expected an integer, got $number.'); } return integer; })(map['retentionDays'])),
      type: pulumi.Input.fromValue(map['type'] as String),
    );
  }
}
