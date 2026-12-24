// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Information about the GKE cluster from which this Backup was created.
class const ClusterMetadataResponse({
  /// Anthos version
  required final pulumi.Input<String> anthosVersion,

  /// A list of the Backup for GKE CRD versions found in the cluster.
  required final pulumi.Input<Map<String, String>> backupCrdVersions,

  /// The source cluster from which this Backup was created. Valid formats: - `projects/*/locations/*/clusters/*` - `projects/*/zones/*/clusters/*` This is inherited from the parent BackupPlan's cluster field.
  required final pulumi.Input<String> cluster,

  /// GKE version
  required final pulumi.Input<String> gkeVersion,

  /// The Kubernetes server version of the source cluster.
  required final pulumi.Input<String> k8sVersion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anthosVersion': anthosVersion,
      'backupCrdVersions': backupCrdVersions,
      'cluster': cluster,
      'gkeVersion': gkeVersion,
      'k8sVersion': k8sVersion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anthosVersion: pulumi.decodeInput(
        map['anthosVersion'],
        pulumi.decodeString,
      ),
      backupCrdVersions: pulumi.decodeInput(
        map['backupCrdVersions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      cluster: pulumi.decodeInput(map['cluster'], pulumi.decodeString),
      gkeVersion: pulumi.decodeInput(map['gkeVersion'], pulumi.decodeString),
      k8sVersion: pulumi.decodeInput(map['k8sVersion'], pulumi.decodeString),
    );
  }
}
