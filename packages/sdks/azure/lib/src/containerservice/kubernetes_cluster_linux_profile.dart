// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kubernetes_cluster_linux_profile_ssh_key.dart';

class const KubernetesClusterLinuxProfile({
  /// The Admin Username for the Cluster. Changing this forces a new resource to be created.
  required final pulumi.Input<String> adminUsername,

  /// An `sshKey` block as defined below.
  required final pulumi.Input<KubernetesClusterLinuxProfileSshKey> sshKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminUsername': adminUsername,
      'sshKey':
          pulumi.Input.mapInputValue<
            KubernetesClusterLinuxProfileSshKey,
            Map<String, dynamic>
          >(sshKey, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminUsername: pulumi.decodeInput(
        map['adminUsername'],
        pulumi.decodeString,
      ),
      sshKey: pulumi.decodeObjectInput(
        map['sshKey'],
        KubernetesClusterLinuxProfileSshKey.fromMap,
      ),
    );
  }
}
