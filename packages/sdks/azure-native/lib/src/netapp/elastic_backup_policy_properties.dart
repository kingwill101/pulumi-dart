// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Elastic Backup Policy properties
class const ElasticBackupPolicyProperties({
  /// Daily backups count to keep
  final pulumi.Input<int?>? dailyBackupsToKeep,

  /// Monthly backups count to keep
  final pulumi.Input<int?>? monthlyBackupsToKeep,

  /// The property to identify whether Backup Policy is enabled or not
  final pulumi.Input<dynamic>? policyState,

  /// Weekly backups count to keep
  final pulumi.Input<int?>? weeklyBackupsToKeep,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailyBackupsToKeep': ?dailyBackupsToKeep,
      'monthlyBackupsToKeep': ?monthlyBackupsToKeep,
      'policyState': ?policyState,
      'weeklyBackupsToKeep': ?weeklyBackupsToKeep,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailyBackupsToKeep: pulumi.decodeOptionalInput(
        map['dailyBackupsToKeep'],
        pulumi.decodeInt,
      ),
      monthlyBackupsToKeep: pulumi.decodeOptionalInput(
        map['monthlyBackupsToKeep'],
        pulumi.decodeInt,
      ),
      policyState: pulumi.decodeOptionalInput(
        map['policyState'],
        (value) => value,
      ),
      weeklyBackupsToKeep: pulumi.decodeOptionalInput(
        map['weeklyBackupsToKeep'],
        pulumi.decodeInt,
      ),
    );
  }
}
