import 'package:pulumi/pulumi.dart' as pulumi;

/// The reason the incident was closed
enum IncidentClassification(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUndetermined("Undetermined"),
  valueTruePositive("TruePositive"),
  valueBenignPositive("BenignPositive"),
  valueFalsePositive("FalsePositive");

  static IncidentClassification fromValue(String value) => switch (value) {
    "Undetermined" => .valueUndetermined,
    "TruePositive" => .valueTruePositive,
    "BenignPositive" => .valueBenignPositive,
    "FalsePositive" => .valueFalsePositive,
    _ => throw ArgumentError('Unknown IncidentClassification value: $value'),
  };
}
