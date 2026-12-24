import 'package:pulumi/pulumi.dart' as pulumi;

/// The strategy for creating the OS disk.
enum OsDiskCreateOption(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  ephemeral("Ephemeral"),
  persistent("Persistent");

  static OsDiskCreateOption fromValue(String value) => switch (value) {
    "Ephemeral" => .ephemeral,
    "Persistent" => .persistent,
    _ => throw ArgumentError('Unknown OsDiskCreateOption value: $value'),
  };
}
