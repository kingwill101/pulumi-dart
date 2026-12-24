import 'package:pulumi/pulumi.dart' as pulumi;

/// Replica failover mode in availability group.
enum Failover(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  automatic("Automatic"),
  manual("Manual");

  static Failover fromValue(String value) => switch (value) {
    "Automatic" => .automatic,
    "Manual" => .manual,
    _ => throw ArgumentError('Unknown Failover value: $value'),
  };
}
