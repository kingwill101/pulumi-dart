// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainCpuTuneVcpuPin({
  /// Specifies the CPU set for pinning virtual CPUs, controlling their execution placement on physical processors.
  required final pulumi.Input<String> cpuSet,

  /// Identifies which virtual CPU is configured for pinning, allowing precise resource allocation and scheduling.
  required final pulumi.Input<double> vcpu,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cpuSet': cpuSet, 'vcpu': vcpu};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuSet: pulumi.decodeInput(map['cpuSet'], pulumi.decodeString),
      vcpu: pulumi.decodeInput(map['vcpu'], pulumi.decodeNumber),
    );
  }
}
