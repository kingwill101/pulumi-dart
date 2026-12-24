import 'package:pulumi/pulumi.dart' as pulumi;

/// Capacity policy.
enum CapacityPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("Default"),
  restricted("Restricted");

  static CapacityPolicy fromValue(String value) => switch (value) {
    "Default" => .default_,
    "Restricted" => .restricted,
    _ => throw ArgumentError('Unknown CapacityPolicy value: $value'),
  };
}
