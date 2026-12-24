import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies how the secondary replica will be initially seeded. AUTOMATIC enables direct seeding. This method will seed the secondary replica over the network. This method does not require you to backup and restore a copy of the primary database on the replica. MANUAL specifies manual seeding (default). This method requires you to create a backup of the database on the primary replica and manually restore that backup on the secondary replica.
enum SeedingMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAUTOMATIC("AUTOMATIC"),
  valueMANUAL("MANUAL");

  static SeedingMode fromValue(String value) => switch (value) {
    "AUTOMATIC" => .valueAUTOMATIC,
    "MANUAL" => .valueMANUAL,
    _ => throw ArgumentError('Unknown SeedingMode value: $value'),
  };
}
