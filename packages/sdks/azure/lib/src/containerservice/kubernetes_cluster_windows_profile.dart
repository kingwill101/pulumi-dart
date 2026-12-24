// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kubernetes_cluster_windows_profile_gmsa.dart';

class const KubernetesClusterWindowsProfile({
  /// The Admin Password for Windows VMs. Length must be between 14 and 123 characters.
  required final pulumi.Input<String> adminPassword,

  /// The Admin Username for Windows VMs. Changing this forces a new resource to be created.
  required final pulumi.Input<String> adminUsername,

  /// A `gmsa` block as defined below.
  final pulumi.Input<KubernetesClusterWindowsProfileGmsa?>? gmsa,

  /// Specifies the type of on-premise license which should be used for Node Pool Windows Virtual Machine. At this time the only possible value is `Windows_Server`.
  final pulumi.Input<String?>? license,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminPassword': adminPassword,
      'adminUsername': adminUsername,
      'gmsa':
          ?pulumi.Input.mapOptionalInputValue<
            KubernetesClusterWindowsProfileGmsa,
            Map<String, dynamic>
          >(gmsa, (value) => value.toMap()),
      'license': ?license,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminPassword: pulumi.decodeInput(
        map['adminPassword'],
        pulumi.decodeString,
      ),
      adminUsername: pulumi.decodeInput(
        map['adminUsername'],
        pulumi.decodeString,
      ),
      gmsa: pulumi.decodeOptionalObjectInput(
        map['gmsa'],
        KubernetesClusterWindowsProfileGmsa.fromMap,
      ),
      license: pulumi.decodeOptionalInput(map['license'], pulumi.decodeString),
    );
  }
}
