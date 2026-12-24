// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainCpuTuneCacheTuneMonitor({
  /// Configures the monitoring level for cache tuning, controlling the granularity of the monitored cache behavior.
  final pulumi.Input<double?>? level,

  /// Sets the number of virtual CPUs to monitor for cache tuning, allowing targeted performance observations.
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
