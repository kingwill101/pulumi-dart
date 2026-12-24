import 'package:pulumi/pulumi.dart' as pulumi;

/// Initial dump parallelism level.
enum PerformanceConfigDumpParallelLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dumpParallelLevelUnspecified("DUMP_PARALLEL_LEVEL_UNSPECIFIED"),
  min("MIN"),
  optimal("OPTIMAL"),
  max("MAX");

  static PerformanceConfigDumpParallelLevel fromValue(String value) =>
      switch (value) {
        "DUMP_PARALLEL_LEVEL_UNSPECIFIED" => .dumpParallelLevelUnspecified,
        "MIN" => .min,
        "OPTIMAL" => .optimal,
        "MAX" => .max,
        _ => throw ArgumentError(
          'Unknown PerformanceConfigDumpParallelLevel value: $value',
        ),
      };
}
