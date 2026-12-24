import 'package:pulumi/pulumi.dart' as pulumi;

/// Performance configuration definition.
class const PerformanceConfigResponse({
  /// Initial dump parallelism level.
  required final pulumi.Input<String> dumpParallelLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dumpParallelLevel': dumpParallelLevel};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dumpParallelLevel: pulumi.decodeInput(
        map['dumpParallelLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
