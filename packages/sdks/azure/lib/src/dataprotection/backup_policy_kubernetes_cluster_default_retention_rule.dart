// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_policy_kubernetes_cluster_default_retention_rule_life_cycle.dart';

class const BackupPolicyKubernetesClusterDefaultRetentionRule({
  /// A `lifeCycle` block as defined below. Changing this forces a new resource to be created.
  required final pulumi.Input<
    List<BackupPolicyKubernetesClusterDefaultRetentionRuleLifeCycle>
  >
  lifeCycles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lifeCycles':
          pulumi.Input.mapInputValue<
            List<BackupPolicyKubernetesClusterDefaultRetentionRuleLifeCycle>,
            List<Map<String, dynamic>>
          >(
            lifeCycles,
            (value) =>
                pulumi.Input.encodeList<
                  BackupPolicyKubernetesClusterDefaultRetentionRuleLifeCycle,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lifeCycles: pulumi.decodeInput(
        map['lifeCycles'],
        (value) => pulumi.decodeObjectList(
          value,
          BackupPolicyKubernetesClusterDefaultRetentionRuleLifeCycle.fromMap,
        ),
      ),
    );
  }
}
