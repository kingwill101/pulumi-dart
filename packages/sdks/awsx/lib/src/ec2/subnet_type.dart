import 'package:pulumi/pulumi.dart' as pulumi;

/// A type of subnet within a VPC.
enum SubnetType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePublic("Public"),
  valuePrivate("Private"),
  valueIsolated("Isolated"),
  valueUnused("Unused");

  static SubnetType fromValue(String value) => switch (value) {
    "Public" => .valuePublic,
    "Private" => .valuePrivate,
    "Isolated" => .valueIsolated,
    "Unused" => .valueUnused,
    _ => throw ArgumentError('Unknown SubnetType value: $value'),
  };
}
