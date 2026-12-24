// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'backup_instance_kubernetes_cluster_backup_datasource_parameters.dart';

/// Input properties used for looking up and filtering BackupInstanceKubernetesCluster resources.
class const BackupInstanceKubernetesClusterState({
  /// A `backupDatasourceParameters` block as defined below. Changing this forces a new resource to be created.
  final pulumi.Input<
    BackupInstanceKubernetesClusterBackupDatasourceParameters?
  >?
  backupDatasourceParameters,

  /// The ID of the Backup Policy. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? backupPolicyId,

  /// The ID of the Kubernetes Cluster. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? kubernetesClusterId,

  /// The location of the Backup Instance Kubernetes Cluster. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Backup Instance Kubernetes Cluster. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The protection state of the Backup Instance Kubernetes Cluster.
  final pulumi.Input<String?>? protectionState,

  /// The name of the Resource Group where snapshots are stored. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? snapshotResourceGroupName,

  /// The ID of the Backup Vault within which the Backup Instance Kubernetes Cluster should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? vaultId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backupDatasourceParameters':
          ?pulumi.Input.mapOptionalInputValue<
            BackupInstanceKubernetesClusterBackupDatasourceParameters,
            Map<String, dynamic>
          >(backupDatasourceParameters, (value) => value.toMap()),
      'backupPolicyId': ?backupPolicyId,
      'kubernetesClusterId': ?kubernetesClusterId,
      'location': ?location,
      'name': ?name,
      'protectionState': ?protectionState,
      'snapshotResourceGroupName': ?snapshotResourceGroupName,
      'vaultId': ?vaultId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backupDatasourceParameters: pulumi.decodeOptionalObjectInput(
        map['backupDatasourceParameters'],
        BackupInstanceKubernetesClusterBackupDatasourceParameters.fromMap,
      ),
      backupPolicyId: pulumi.decodeOptionalInput(
        map['backupPolicyId'],
        pulumi.decodeString,
      ),
      kubernetesClusterId: pulumi.decodeOptionalInput(
        map['kubernetesClusterId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protectionState: pulumi.decodeOptionalInput(
        map['protectionState'],
        pulumi.decodeString,
      ),
      snapshotResourceGroupName: pulumi.decodeOptionalInput(
        map['snapshotResourceGroupName'],
        pulumi.decodeString,
      ),
      vaultId: pulumi.decodeOptionalInput(map['vaultId'], pulumi.decodeString),
    );
  }
}
