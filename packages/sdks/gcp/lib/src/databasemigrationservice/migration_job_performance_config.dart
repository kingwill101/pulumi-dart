// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MigrationJobPerformanceConfig({
  /// Initial dump parallelism level.
  /// Possible values are: `MIN`, `OPTIMAL`, `MAX`.
  final pulumi.Input<String?>? dumpParallelLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'dumpParallelLevel': ?dumpParallelLevel};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dumpParallelLevel: pulumi.decodeOptionalInput(
        map['dumpParallelLevel'],
        pulumi.decodeString,
      ),
    );
  }
}
