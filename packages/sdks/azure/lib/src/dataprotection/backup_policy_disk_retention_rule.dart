// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_policy_disk_retention_rule_criteria.dart';

class const BackupPolicyDiskRetentionRule({
  /// A `criteria` block as defined below. Changing this forces a new Backup Policy Disk to be created.
  required final pulumi.Input<BackupPolicyDiskRetentionRuleCriteria> criteria,

  /// Duration of deletion after given timespan. It should follow `ISO 8601` duration format. Changing this forces a new Backup Policy Disk to be created.
  required final pulumi.Input<String> duration,

  /// The name which should be used for this retention rule. Changing this forces a new Backup Policy Disk to be created.
  required final pulumi.Input<String> name,

  /// Retention Tag priority. Changing this forces a new Backup Policy Disk to be created.
  required final pulumi.Input<int> priority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'criteria':
          pulumi.Input.mapInputValue<
            BackupPolicyDiskRetentionRuleCriteria,
            Map<String, dynamic>
          >(criteria, (value) => value.toMap()),
      'duration': duration,
      'name': name,
      'priority': priority,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      criteria: pulumi.decodeObjectInput(
        map['criteria'],
        BackupPolicyDiskRetentionRuleCriteria.fromMap,
      ),
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
    );
  }
}
