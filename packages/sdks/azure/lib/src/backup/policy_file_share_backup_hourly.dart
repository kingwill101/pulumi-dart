// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PolicyFileShareBackupHourly({
  /// Specifies the interval at which backup needs to be triggered. Possible values are `4`, `6`, `8` and `12`.
  required final pulumi.Input<int> interval,

  /// Specifies the start time of the hourly backup. The time format should be in 24-hour format. Times must be either on the hour or half hour (e.g. 12:00, 12:30, 13:00, etc.).
  required final pulumi.Input<String> startTime,

  /// Species the duration of the backup window in hours. Details could be found [here](https://learn.microsoft.com/en-us/azure/backup/backup-azure-files-faq#what-does-the-duration-attribute-in-azure-files-backup-policy-signify-).
  required final pulumi.Input<int> windowDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'interval': interval,
      'startTime': startTime,
      'windowDuration': windowDuration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeInt),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
      windowDuration: pulumi.decodeInput(
        map['windowDuration'],
        pulumi.decodeInt,
      ),
    );
  }
}
