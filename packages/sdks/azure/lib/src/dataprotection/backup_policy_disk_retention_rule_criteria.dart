// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BackupPolicyDiskRetentionRuleCriteria({
  /// Possible values are `AllBackup`, `FirstOfDay`, `FirstOfWeek`, `FirstOfMonth` and `FirstOfYear`. These values mean the first successful backup of the day/week/month/year. Changing this forces a new Backup Policy Disk to be created.
  final pulumi.Input<String?>? absoluteCriteria,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'absoluteCriteria': ?absoluteCriteria};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      absoluteCriteria: pulumi.decodeOptionalInput(
        map['absoluteCriteria'],
        pulumi.decodeString,
      ),
    );
  }
}
