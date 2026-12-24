import 'package:pulumi/pulumi.dart' as pulumi;

/// The kind of the entity.
enum ThreatIntelligenceResourceInnerKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueIndicator("indicator");

  static ThreatIntelligenceResourceInnerKind fromValue(String value) =>
      switch (value) {
        "indicator" => .valueIndicator,
        _ => throw ArgumentError(
          'Unknown ThreatIntelligenceResourceInnerKind value: $value',
        ),
      };
}
