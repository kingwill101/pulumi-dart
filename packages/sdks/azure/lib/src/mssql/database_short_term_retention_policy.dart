// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DatabaseShortTermRetentionPolicy({
  /// The hours between each differential backup. This is only applicable to live databases but not dropped databases. Value has to be `12` or `24`. Defaults to `12` hours.
  final pulumi.Input<int?>? backupIntervalInHours,

  /// Point In Time Restore configuration. Value has to be between `1` and `35`.
  required final pulumi.Input<int> retentionDays,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupIntervalInHours': ?backupIntervalInHours,
      'retentionDays': retentionDays,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupIntervalInHours: pulumi.decodeOptionalInput(
        map['backupIntervalInHours'],
        pulumi.decodeInt,
      ),
      retentionDays: pulumi.decodeInput(map['retentionDays'], pulumi.decodeInt),
    );
  }
}
