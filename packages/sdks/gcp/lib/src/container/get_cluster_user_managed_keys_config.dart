// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterUserManagedKeysConfig({
  /// The Certificate Authority Service caPool to use for the aggreation CA in this cluster.
  required final pulumi.Input<String> aggregationCa,

  /// The Certificate Authority Service caPool to use for the cluster CA in this cluster.
  required final pulumi.Input<String> clusterCa,

  /// The Cloud KMS cryptoKey to use for Confidential Hyperdisk on the control plane nodes.
  required final pulumi.Input<String> controlPlaneDiskEncryptionKey,

  /// The Cloud KMS cryptoKey versions to use for Confidential Hyperdisk on the control plane nodes.
  required final pulumi.Input<List<String>>
  controlPlaneDiskEncryptionKeyVersions,

  /// The Certificate Authority Service caPool to use for the etcd API CA in this cluster.
  required final pulumi.Input<String> etcdApiCa,

  /// The Certificate Authority Service caPool to use for the etcd peer CA in this cluster.
  required final pulumi.Input<String> etcdPeerCa,

  /// Resource path of the Cloud KMS cryptoKey to use for encryption of internal etcd backups.
  required final pulumi.Input<String> gkeopsEtcdBackupEncryptionKey,

  /// The Cloud KMS cryptoKeyVersions to use for signing service account JWTs issued by this cluster.
  required final pulumi.Input<List<String>> serviceAccountSigningKeys,

  /// The Cloud KMS cryptoKeyVersions to use for verifying service account JWTs issued by this cluster.
  required final pulumi.Input<List<String>> serviceAccountVerificationKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aggregationCa': aggregationCa,
      'clusterCa': clusterCa,
      'controlPlaneDiskEncryptionKey': controlPlaneDiskEncryptionKey,
      'controlPlaneDiskEncryptionKeyVersions':
          controlPlaneDiskEncryptionKeyVersions,
      'etcdApiCa': etcdApiCa,
      'etcdPeerCa': etcdPeerCa,
      'gkeopsEtcdBackupEncryptionKey': gkeopsEtcdBackupEncryptionKey,
      'serviceAccountSigningKeys': serviceAccountSigningKeys,
      'serviceAccountVerificationKeys': serviceAccountVerificationKeys,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aggregationCa: pulumi.decodeInput(
        map['aggregationCa'],
        pulumi.decodeString,
      ),
      clusterCa: pulumi.decodeInput(map['clusterCa'], pulumi.decodeString),
      controlPlaneDiskEncryptionKey: pulumi.decodeInput(
        map['controlPlaneDiskEncryptionKey'],
        pulumi.decodeString,
      ),
      controlPlaneDiskEncryptionKeyVersions: pulumi.decodeInput(
        map['controlPlaneDiskEncryptionKeyVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      etcdApiCa: pulumi.decodeInput(map['etcdApiCa'], pulumi.decodeString),
      etcdPeerCa: pulumi.decodeInput(map['etcdPeerCa'], pulumi.decodeString),
      gkeopsEtcdBackupEncryptionKey: pulumi.decodeInput(
        map['gkeopsEtcdBackupEncryptionKey'],
        pulumi.decodeString,
      ),
      serviceAccountSigningKeys: pulumi.decodeInput(
        map['serviceAccountSigningKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceAccountVerificationKeys: pulumi.decodeInput(
        map['serviceAccountVerificationKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
