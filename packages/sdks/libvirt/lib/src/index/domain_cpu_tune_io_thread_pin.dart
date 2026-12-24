// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainCpuTuneIoThreadPin({
  /// Specifies which CPUs IO threads can be pinned to, allowing for optimized resource allocation in IO operations.
  required final pulumi.Input<String> cpuSet,

  /// Identifies the specific IO thread that can be pinned to designated CPUs, impacting data processing efficiency.
  required final pulumi.Input<double> ioThread,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cpuSet': cpuSet, 'ioThread': ioThread};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpuSet: pulumi.decodeInput(map['cpuSet'], pulumi.decodeString),
      ioThread: pulumi.decodeInput(map['ioThread'], pulumi.decodeNumber),
    );
  }
}
