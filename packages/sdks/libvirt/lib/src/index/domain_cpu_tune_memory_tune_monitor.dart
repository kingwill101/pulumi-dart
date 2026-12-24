// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainCpuTuneMemoryTuneMonitor({
  /// Sets the monitoring level for memory tuning, which determines how detailed the monitoring information is.
  final pulumi.Input<double?>? level,

  /// Specifies the number of virtual CPUs to monitor in the context of memory tuning, focusing resource analysis.
  final pulumi.Input<String?>? vcpus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'level': ?level, 'vcpus': ?vcpus};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      level: pulumi.decodeOptionalInput(map['level'], pulumi.decodeNumber),
      vcpus: pulumi.decodeOptionalInput(map['vcpus'], pulumi.decodeString),
    );
  }
}
