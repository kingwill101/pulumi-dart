// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_kubernetes_cluster_linux_profile_ssh_key.dart';

class const GetKubernetesClusterLinuxProfile({
  /// The username associated with the administrator account of the Windows VMs.
  required final pulumi.Input<String> adminUsername,

  /// An `sshKey` block as defined below.
  required final pulumi.Input<List<GetKubernetesClusterLinuxProfileSshKey>>
  sshKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminUsername': adminUsername,
      'sshKeys':
          pulumi.Input.mapInputValue<
            List<GetKubernetesClusterLinuxProfileSshKey>,
            List<Map<String, dynamic>>
          >(
            sshKeys,
            (value) =>
                pulumi.Input.encodeList<
                  GetKubernetesClusterLinuxProfileSshKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminUsername: pulumi.decodeInput(
        map['adminUsername'],
        pulumi.decodeString,
      ),
      sshKeys: pulumi.decodeInput(
        map['sshKeys'],
        (value) => pulumi.decodeObjectList(
          value,
          GetKubernetesClusterLinuxProfileSshKey.fromMap,
        ),
      ),
    );
  }
}
