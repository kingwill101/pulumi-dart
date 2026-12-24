import 'package:pulumi/pulumi.dart' as pulumi;

/// Failover speed: NA, Slow, Fast
enum FailoverTier(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notAvailable("NotAvailable"),
  slow("Slow"),
  fast("Fast"),
  super_("Super");

  static FailoverTier fromValue(String value) => switch (value) {
    "NotAvailable" => .notAvailable,
    "Slow" => .slow,
    "Fast" => .fast,
    "Super" => .super_,
    _ => throw ArgumentError('Unknown FailoverTier value: $value'),
  };
}
