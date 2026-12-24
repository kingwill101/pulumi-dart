// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_policy_postgresql_retention_rule_criteria.dart';

class const BackupPolicyPostgresqlRetentionRule({
  /// A `criteria` block as defined below. Changing this forces a new Backup Policy PostgreSQL to be created.
  required final pulumi.Input<BackupPolicyPostgresqlRetentionRuleCriteria>
  criteria,

  /// Duration after which the backup is deleted. It should follow `ISO 8601` duration format. Changing this forces a new Backup Policy PostgreSQL to be created.
  required final pulumi.Input<String> duration,

  /// The name which should be used for this retention rule. Changing this forces a new Backup Policy PostgreSQL to be created.
  required final pulumi.Input<String> name,

  /// Specifies the priority of the rule. The priority number must be unique for each rule. The lower the priority number, the higher the priority of the rule. Changing this forces a new Backup Policy PostgreSQL to be created.
  required final pulumi.Input<int> priority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'criteria':
          pulumi.Input.mapInputValue<
            BackupPolicyPostgresqlRetentionRuleCriteria,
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
        BackupPolicyPostgresqlRetentionRuleCriteria.fromMap,
      ),
      duration: pulumi.decodeInput(map['duration'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
    );
  }
}
