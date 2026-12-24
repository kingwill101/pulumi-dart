// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_file_share_backup_hourly.dart';

class const PolicyFileShareBackup({
  /// Sets the backup frequency. Possible values are `Daily` and `Hourly`.
  ///
  /// &gt; **Note:** This argument is made available for consistency with VM backup policies and to allow for potential future support of weekly backups
  required final pulumi.Input<String> frequency,

  /// A `hourly` block defined as below. This is required when `frequency` is set to `Hourly`.
  final pulumi.Input<PolicyFileShareBackupHourly?>? hourly,

  /// The time of day to perform the backup in 24-hour format. Times must be either on the hour or half hour (e.g. 12:00, 12:30, 13:00, etc.)
  ///
  /// &gt; **Note:** `time` is required when `frequency` is set to `Daily`.
  final pulumi.Input<String?>? time,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'frequency': frequency,
      'hourly':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyFileShareBackupHourly,
            Map<String, dynamic>
          >(hourly, (value) => value.toMap()),
      'time': ?time,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      frequency: pulumi.decodeInput(map['frequency'], pulumi.decodeString),
      hourly: pulumi.decodeOptionalObjectInput(
        map['hourly'],
        PolicyFileShareBackupHourly.fromMap,
      ),
      time: pulumi.decodeOptionalInput(map['time'], pulumi.decodeString),
    );
  }
}
