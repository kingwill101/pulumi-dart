// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VmwareAdminClusterControlPlaneNode({
  /// The number of vCPUs for the control-plane node of the admin cluster.
  final pulumi.Input<int?>? cpus,

  /// The number of mebibytes of memory for the control-plane node of the admin cluster.
  final pulumi.Input<int?>? memory,

  /// The number of control plane nodes for this VMware admin cluster.
  final pulumi.Input<int?>? replicas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpus': ?cpus,
      'memory': ?memory,
      'replicas': ?replicas,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpus: pulumi.decodeOptionalInput(map['cpus'], pulumi.decodeInt),
      memory: pulumi.decodeOptionalInput(map['memory'], pulumi.decodeInt),
      replicas: pulumi.decodeOptionalInput(map['replicas'], pulumi.decodeInt),
    );
  }
}
