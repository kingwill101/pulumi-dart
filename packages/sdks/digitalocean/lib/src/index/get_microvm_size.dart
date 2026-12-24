// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetMicrovmSize({
  /// The number of vCPUs.
  required final pulumi.Input<int> cpu,

  /// The size of the attached disk in GB.
  required final pulumi.Input<int> disk,

  /// The amount of memory in MiB.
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
