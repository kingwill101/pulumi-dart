// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainCpuTuneVcpuSched({
  /// Sets the priority for virtual CPU scheduling, affecting execution order between competing CPU tasks.
  final pulumi.Input<double?>? priority,

  /// Specifies the type of scheduler for virtual CPUs, determining how they share and compete for CPU resources.
  final pulumi.Input<String?>? scheduler,

  /// Configures the specific virtual CPUs affected by the scheduling policies, influencing performance and resource use.
  required final pulumi.Input<String> vcpus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'priority': ?priority,
      'scheduler': ?scheduler,
      'vcpus': vcpus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      priority: pulumi.decodeOptionalInput(
        map['priority'],
        pulumi.decodeNumber,
      ),
      scheduler: pulumi.decodeOptionalInput(
        map['scheduler'],
        pulumi.decodeString,
      ),
      vcpus: pulumi.decodeInput(map['vcpus'], pulumi.decodeString),
    );
  }
}
