// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainCpuTuneEmulatorPin({
  /// Sets which CPUs the emulator can be pinned to, allowing for controlled CPU allocation and enhanced performance.
  required final pulumi.Input<String> cpuSet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'cpuSet': cpuSet};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(cpuSet: pulumi.decodeInput(map['cpuSet'], pulumi.decodeString));
  }
}
