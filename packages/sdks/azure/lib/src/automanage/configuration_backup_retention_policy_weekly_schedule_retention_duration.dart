// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConfigurationBackupRetentionPolicyWeeklyScheduleRetentionDuration({
  /// The count of the retention duration of the backup policy. Valid value inside `dailySchedule` is `7` to `9999` and inside `weeklySchedule` is `1` to `5163`.
  final pulumi.Input<int?>? count,

  /// The duration type of the retention duration of the backup policy. Valid value inside `dailySchedule` is `Days` and inside `weeklySchedule` is `Weeks`. Defaults to `Days`.
  final pulumi.Input<String?>? durationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': ?count, 'durationType': ?durationType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeOptionalInput(map['count'], pulumi.decodeInt),
      durationType: pulumi.decodeOptionalInput(
        map['durationType'],
        pulumi.decodeString,
      ),
    );
  }
}
