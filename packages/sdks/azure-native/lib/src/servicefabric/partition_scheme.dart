import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies how the service is partitioned.
enum PartitionScheme(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSingleton("Singleton"),
  valueUniformInt64Range("UniformInt64Range"),
  valueNamed("Named");

  static PartitionScheme fromValue(String value) => switch (value) {
    "Singleton" => .valueSingleton,
    "UniformInt64Range" => .valueUniformInt64Range,
    "Named" => .valueNamed,
    _ => throw ArgumentError('Unknown PartitionScheme value: $value'),
  };
}
