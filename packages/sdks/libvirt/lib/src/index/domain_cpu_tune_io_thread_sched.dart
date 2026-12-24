// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainCpuTuneIoThreadSched({
  /// Specifies the number of IO threads to schedule, influencing concurrent IO operations for the domain's workloads.
  required final pulumi.Input<String> ioThreads,

  /// Sets the priority for IO thread scheduling, affecting their processing precedence relative to other tasks.
  final pulumi.Input<double?>? priority,

  /// Configures the specific scheduler type for IO threads, impacting how resources are allocated and handled.
  final pulumi.Input<String?>? scheduler,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ioThreads': ioThreads,
      'priority': ?priority,
      'scheduler': ?scheduler,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ioThreads: pulumi.decodeInput(map['ioThreads'], pulumi.decodeString),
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
