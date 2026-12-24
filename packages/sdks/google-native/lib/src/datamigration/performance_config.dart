// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'performance_config_dump_parallel_level.dart';

/// Performance configuration definition.
class const PerformanceConfig({
  /// Initial dump parallelism level.
  final pulumi.Input<PerformanceConfigDumpParallelLevel?>? dumpParallelLevel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dumpParallelLevel':
          ?pulumi.Input.mapOptionalInputValue<
            PerformanceConfigDumpParallelLevel,
            String
          >(dumpParallelLevel, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dumpParallelLevel: pulumi.decodeEnumOptionalInput(
        map['dumpParallelLevel'],
        PerformanceConfigDumpParallelLevel.fromValue,
      ),
    );
  }
}
