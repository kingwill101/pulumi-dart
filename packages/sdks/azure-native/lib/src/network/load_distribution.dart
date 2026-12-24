import 'package:pulumi/pulumi.dart' as pulumi;

/// The load distribution policy for this rule.
enum LoadDistribution(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDefault("Default"),
  valueSourceIP("SourceIP"),
  valueSourceIPProtocol("SourceIPProtocol");

  static LoadDistribution fromValue(String value) => switch (value) {
    "Default" => .valueDefault,
    "SourceIP" => .valueSourceIP,
    "SourceIPProtocol" => .valueSourceIPProtocol,
    _ => throw ArgumentError('Unknown LoadDistribution value: $value'),
  };
}
