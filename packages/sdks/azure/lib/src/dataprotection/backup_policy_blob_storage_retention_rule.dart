// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_policy_blob_storage_retention_rule_criteria.dart';
import 'backup_policy_blob_storage_retention_rule_life_cycle.dart';

class const BackupPolicyBlobStorageRetentionRule({
  /// A `criteria` block as defined below. Changing this forces a new Backup Policy Blob Storage to be created.
  required final pulumi.Input<BackupPolicyBlobStorageRetentionRuleCriteria>
  criteria,

  /// A `lifeCycle` block as defined below. Changing this forces a new Backup Policy Blob Storage to be created.
  required final pulumi.Input<BackupPolicyBlobStorageRetentionRuleLifeCycle>
  lifeCycle,

  /// The name which should be used for this retention rule. Changing this forces a new Backup Policy Blob Storage to be created.
  required final pulumi.Input<String> name,

  /// Specifies the priority of the rule. The priority number must be unique for each rule. The lower the priority number, the higher the priority of the rule. Changing this forces a new Backup Policy Blob Storage to be created.
  required final pulumi.Input<int> priority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'criteria':
          pulumi.Input.mapInputValue<
            BackupPolicyBlobStorageRetentionRuleCriteria,
            Map<String, dynamic>
          >(criteria, (value) => value.toMap()),
      'lifeCycle':
          pulumi.Input.mapInputValue<
            BackupPolicyBlobStorageRetentionRuleLifeCycle,
            Map<String, dynamic>
          >(lifeCycle, (value) => value.toMap()),
      'name': name,
      'priority': priority,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      criteria: pulumi.decodeObjectInput(
        map['criteria'],
        BackupPolicyBlobStorageRetentionRuleCriteria.fromMap,
      ),
      lifeCycle: pulumi.decodeObjectInput(
        map['lifeCycle'],
        BackupPolicyBlobStorageRetentionRuleLifeCycle.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
    );
  }
}
