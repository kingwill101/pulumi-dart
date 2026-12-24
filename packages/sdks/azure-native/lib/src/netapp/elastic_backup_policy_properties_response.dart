// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Elastic Backup Policy properties
class const ElasticBackupPolicyPropertiesResponse({
  /// The number of volumes currently using this Backup Policy.
  required final pulumi.Input<int> assignedVolumesCount,

  /// Daily backups count to keep
  final pulumi.Input<int?>? dailyBackupsToKeep,

  /// Monthly backups count to keep
  final pulumi.Input<int?>? monthlyBackupsToKeep,

  /// The property to identify whether Backup Policy is enabled or not
  final pulumi.Input<String?>? policyState,

  /// Azure lifecycle management.
  required final pulumi.Input<String> provisioningState,

  /// Weekly backups count to keep
  final pulumi.Input<int?>? weeklyBackupsToKeep,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assignedVolumesCount': assignedVolumesCount,
      'dailyBackupsToKeep': ?dailyBackupsToKeep,
      'monthlyBackupsToKeep': ?monthlyBackupsToKeep,
      'policyState': ?policyState,
      'provisioningState': provisioningState,
      'weeklyBackupsToKeep': ?weeklyBackupsToKeep,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assignedVolumesCount: pulumi.decodeInput(
        map['assignedVolumesCount'],
        pulumi.decodeInt,
      ),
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
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      weeklyBackupsToKeep: pulumi.decodeOptionalInput(
        map['weeklyBackupsToKeep'],
        pulumi.decodeInt,
      ),
    );
  }
}
