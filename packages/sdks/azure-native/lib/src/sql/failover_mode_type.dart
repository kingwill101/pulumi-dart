import 'package:pulumi/pulumi.dart' as pulumi;

/// The link failover mode - can be Manual if intended to be used for two-way failover with a supported SQL Server, or None for one-way failover to Azure.
enum FailoverModeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueManual("Manual");

  static FailoverModeType fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "Manual" => .valueManual,
    _ => throw ArgumentError('Unknown FailoverModeType value: $value'),
  };
}
