import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of transform this stage is executing.
enum ExecutionStageSummaryKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknownKind("UNKNOWN_KIND"),
  parDoKind("PAR_DO_KIND"),
  groupByKeyKind("GROUP_BY_KEY_KIND"),
  flattenKind("FLATTEN_KIND"),
  readKind("READ_KIND"),
  writeKind("WRITE_KIND"),
  constantKind("CONSTANT_KIND"),
  singletonKind("SINGLETON_KIND"),
  shuffleKind("SHUFFLE_KIND");

  static ExecutionStageSummaryKind fromValue(String value) => switch (value) {
    "UNKNOWN_KIND" => .unknownKind,
    "PAR_DO_KIND" => .parDoKind,
    "GROUP_BY_KEY_KIND" => .groupByKeyKind,
    "FLATTEN_KIND" => .flattenKind,
    "READ_KIND" => .readKind,
    "WRITE_KIND" => .writeKind,
    "CONSTANT_KIND" => .constantKind,
    "SINGLETON_KIND" => .singletonKind,
    "SHUFFLE_KIND" => .shuffleKind,
    _ => throw ArgumentError('Unknown ExecutionStageSummaryKind value: $value'),
  };
}
