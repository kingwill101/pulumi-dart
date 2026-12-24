import 'package:pulumi/pulumi.dart' as pulumi;

/// Azure AVS Node type
enum AzureAvsNodeType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unknown("Unknown"),
  aV36("AV36"),
  aV36P("AV36P"),
  aV52("AV52"),
  aV64("AV64");

  static AzureAvsNodeType fromValue(String value) => switch (value) {
    "Unknown" => .unknown,
    "AV36" => .aV36,
    "AV36P" => .aV36P,
    "AV52" => .aV52,
    "AV64" => .aV64,
    _ => throw ArgumentError('Unknown AzureAvsNodeType value: $value'),
  };
}
