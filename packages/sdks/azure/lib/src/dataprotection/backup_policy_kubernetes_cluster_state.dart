// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_policy_kubernetes_cluster_default_retention_rule.dart';
import 'backup_policy_kubernetes_cluster_retention_rule.dart';

/// Input properties used for looking up and filtering BackupPolicyKubernetesCluster resources.
class const BackupPolicyKubernetesClusterState({
  /// Specifies a list of repeating time interval. It supports weekly back. It should follow `ISO 8601` repeating time interval. Changing this forces a new resource to be created.
  final pulumi.Input<List<String>?>? backupRepeatingTimeIntervals,

  /// A `defaultRetentionRule` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<BackupPolicyKubernetesClusterDefaultRetentionRule?>?
  defaultRetentionRule,

  /// The name which should be used for the Backup Policy Kubernetes Cluster. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Backup Policy Kubernetes Cluster should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? resourceGroupName,

  /// One or more `retentionRule` blocks as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<List<BackupPolicyKubernetesClusterRetentionRule>?>?
  retentionRules,

  /// Specifies the Time Zone which should be used by the backup schedule. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? timeZone,

  /// The name of the Backup Vault where the Backup Policy Kubernetes Cluster should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? vaultName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupRepeatingTimeIntervals': ?backupRepeatingTimeIntervals,
      'defaultRetentionRule':
          ?pulumi.Input.mapOptionalInputValue<
            BackupPolicyKubernetesClusterDefaultRetentionRule,
            Map<String, dynamic>
          >(defaultRetentionRule, (value) => value.toMap()),
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'retentionRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<BackupPolicyKubernetesClusterRetentionRule>,
            List<Map<String, dynamic>>
          >(
            retentionRules,
            (value) =>
                pulumi.Input.encodeList<
                  BackupPolicyKubernetesClusterRetentionRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'timeZone': ?timeZone,
      'vaultName': ?vaultName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupRepeatingTimeIntervals: pulumi.decodeOptionalInput(
        map['backupRepeatingTimeIntervals'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultRetentionRule: pulumi.decodeOptionalObjectInput(
        map['defaultRetentionRule'],
        BackupPolicyKubernetesClusterDefaultRetentionRule.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptionalInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      retentionRules: pulumi.decodeOptionalInput(
        map['retentionRules'],
        (value) => pulumi.decodeObjectList(
          value,
          BackupPolicyKubernetesClusterRetentionRule.fromMap,
        ),
      ),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
      vaultName: pulumi.decodeOptionalInput(
        map['vaultName'],
        pulumi.decodeString,
      ),
    );
  }
}
