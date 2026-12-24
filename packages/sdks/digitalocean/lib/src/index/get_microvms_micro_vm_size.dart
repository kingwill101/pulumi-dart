// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMicrovmsMicroVmSize({
  /// Number of vCPUs
  required final pulumi.Input<int> cpu,

  /// Attached disk in GB (provisioned with the size)
  required final pulumi.Input<int> disk,

  /// Memory in MiB
  required final pulumi.Input<int> memory,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cpu': cpu, 'disk': disk, 'memory': memory};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeInput(map['cpu'], pulumi.decodeInt),
      disk: pulumi.decodeInput(map['disk'], pulumi.decodeInt),
      memory: pulumi.decodeInput(map['memory'], pulumi.decodeInt),
    );
  }
}
