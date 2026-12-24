// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ProfilingGroupAgentOrchestrationConfig({
  /// (Required) Boolean that specifies whether the profiling agent collects profiling data or
  required final pulumi.Input<bool> profilingEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'profilingEnabled': profilingEnabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      profilingEnabled: pulumi.decodeInput(
        map['profilingEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
