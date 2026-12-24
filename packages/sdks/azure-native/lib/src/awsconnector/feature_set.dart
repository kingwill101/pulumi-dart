import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the feature set supported by the new organization. Each feature set supports different levels of functionality.
enum FeatureSet(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  aLL("ALL"),
  cONSOLIDATEDBILLING("CONSOLIDATED_BILLING");

  static FeatureSet fromValue(String value) => switch (value) {
    "ALL" => .aLL,
    "CONSOLIDATED_BILLING" => .cONSOLIDATEDBILLING,
    _ => throw ArgumentError('Unknown FeatureSet value: $value'),
  };
}
