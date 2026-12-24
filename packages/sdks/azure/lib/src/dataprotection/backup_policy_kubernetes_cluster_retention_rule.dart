// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_policy_kubernetes_cluster_retention_rule_criteria.dart';
import 'backup_policy_kubernetes_cluster_retention_rule_life_cycle.dart';

class const BackupPolicyKubernetesClusterRetentionRule({
  /// A `criteria` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<
    BackupPolicyKubernetesClusterRetentionRuleCriteria
  >
  criteria,

  /// A `lifeCycle` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<
    List<BackupPolicyKubernetesClusterRetentionRuleLifeCycle>
  >
  lifeCycles,

  /// The name which should be used for this retention rule. Changing this forces a new resource to be created.
  required final pulumi.Input<String> name,

  /// Specifies the priority of the rule. The priority number must be unique for each rule. The lower the priority number, the higher the priority of the rule. Changing this forces a new resource to be created.
  required final pulumi.Input<int> priority,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'criteria':
          pulumi.Input.mapInputValue<
            BackupPolicyKubernetesClusterRetentionRuleCriteria,
            Map<String, dynamic>
          >(criteria, (value) => value.toMap()),
      'lifeCycles':
          pulumi.Input.mapInputValue<
            List<BackupPolicyKubernetesClusterRetentionRuleLifeCycle>,
            List<Map<String, dynamic>>
          >(
            lifeCycles,
            (value) =>
                pulumi.Input.encodeList<
                  BackupPolicyKubernetesClusterRetentionRuleLifeCycle,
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
        BackupPolicyKubernetesClusterRetentionRuleCriteria.fromMap,
      ),
      lifeCycles: pulumi.decodeInput(
        map['lifeCycles'],
        (value) => pulumi.decodeObjectList(
          value,
          BackupPolicyKubernetesClusterRetentionRuleLifeCycle.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
    );
  }
}
