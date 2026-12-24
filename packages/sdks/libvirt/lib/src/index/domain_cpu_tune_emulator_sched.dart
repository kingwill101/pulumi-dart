// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainCpuTuneEmulatorSched({
  /// Sets the priority level for the emulator's scheduling, influencing its responsiveness relative to other processes.
  final pulumi.Input<double?>? priority,

  /// Specifies the scheduler type for the emulator, determining how tasks are scheduled and executed on CPUs.
  final pulumi.Input<String?>? scheduler,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'priority': ?priority, 'scheduler': ?scheduler};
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
    );
  }
}
