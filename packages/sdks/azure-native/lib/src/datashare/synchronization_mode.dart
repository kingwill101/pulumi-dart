import 'package:pulumi/pulumi.dart' as pulumi;

/// Synchronization mode
enum SynchronizationMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIncremental("Incremental"),
  valueFullSync("FullSync");

  static SynchronizationMode fromValue(String value) => switch (value) {
    "Incremental" => .valueIncremental,
    "FullSync" => .valueFullSync,
    _ => throw ArgumentError('Unknown SynchronizationMode value: $value'),
  };
}
