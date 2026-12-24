// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_policy_mysql_flexible_server_retention_rule_criteria.dart';
import 'backup_policy_mysql_flexible_server_retention_rule_life_cycle.dart';

class const BackupPolicyMysqlFlexibleServerRetentionRule({
  /// A `criteria` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<
    BackupPolicyMysqlFlexibleServerRetentionRuleCriteria
  >
  criteria,

  /// A `lifeCycle` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<
    List<BackupPolicyMysqlFlexibleServerRetentionRuleLifeCycle>
  >
  lifeCycles,

  /// Specifies the name of the retention rule. Changing this forces a new resource to be created.
  required final pulumi.Input<String> name,

  /// Specifies the priority of the rule. The priority number must be unique for each rule. The lower the priority number, the higher the priority of the rule. Changing this forces a new resource to be created.
  required final pulumi.Input<int> priority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'criteria':
          pulumi.Input.mapInputValue<
            BackupPolicyMysqlFlexibleServerRetentionRuleCriteria,
            Map<String, dynamic>
          >(criteria, (value) => value.toMap()),
      'lifeCycles':
          pulumi.Input.mapInputValue<
            List<BackupPolicyMysqlFlexibleServerRetentionRuleLifeCycle>,
            List<Map<String, dynamic>>
          >(
            lifeCycles,
            (value) =>
                pulumi.Input.encodeList<
                  BackupPolicyMysqlFlexibleServerRetentionRuleLifeCycle,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'priority': priority,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      criteria: pulumi.decodeObjectInput(
        map['criteria'],
        BackupPolicyMysqlFlexibleServerRetentionRuleCriteria.fromMap,
      ),
      lifeCycles: pulumi.decodeInput(
        map['lifeCycles'],
        (value) => pulumi.decodeObjectList(
          value,
          BackupPolicyMysqlFlexibleServerRetentionRuleLifeCycle.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
    );
  }
}
